"""国土数値情報 N03 行政区域データの過去年（各年 1 月 1 日時点）のダウンロード。

N03 は年ごとに全国版が配布されている。令和 7 年（2025）の版は administrative_boundary.py が
取り込み、ここでは 2015〜2025 の各年を、市区町村ごとに 1 行へまとめた Parquet にして配置する
（boundary.municipalities_history の元になる）。

年ごとの zip は 240〜760MB あり、展開後の GML は取り込まず Shapefile だけを使う。
Shapefile は 1 年あたり 12 万行のポリゴンなので、1 年ずつ DuckDB (spatial) で市区町村ごとに
まとめて Parquet に書き、zip と展開したファイルをすぐ削除する。変換済みの年は
スキップするため、途中で中断しても再実行で続きから処理できる。

CI (GitHub Actions) では時間・ディスクの制約からダウンロードを行わない（NLFTP_SKIP_N03_HISTORY 参照）。
過去年の内容は変わらないので、手元で一度作れば足りる。

データソース: 行政区域データ（N03、世界測地系）
https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N03-2025.html
"""

import logging
import os
import zipfile
from pathlib import Path

import duckdb

from pipelines.download import download

logger = logging.getLogger("pipelines")

# 取り込む年（各年 1 月 1 日時点）。新しい年が配布されたら足す
YEARS = tuple(range(2015, 2026))

DATA_URL = "https://nlftp.mlit.go.jp/ksj/gml/data/N03/N03-{year}/{name}"


def history_skipped() -> bool:
    """過去年の取り込みをスキップするかどうか。

    NLFTP_SKIP_N03_HISTORY=1 で明示的にスキップ、=0 で明示的に実行する。
    未指定の場合、CI (GitHub Actions) では自動的にスキップする。
    """
    flag = os.environ.get("NLFTP_SKIP_N03_HISTORY")
    if flag is not None:
        return flag == "1"
    return os.environ.get("GITHUB_ACTIONS") == "true"


def _years() -> tuple[int, ...]:
    """処理対象の年。NLFTP_N03_HISTORY_YEARS（カンマ区切り、例: "2015,2020"）で絞り込める。"""
    env = os.environ.get("NLFTP_N03_HISTORY_YEARS")
    if env:
        return tuple(int(y) for y in env.split(",") if y.strip())
    return YEARS


def _zip_name(year: int) -> str:
    """配布ファイル名。2019 年までは年が 2 桁、2020 年からは 4 桁。"""
    stamp = f"{year}0101" if year >= 2020 else f"{year % 100:02d}0101"
    return f"N03-{stamp}_GML.zip"


def _decode(value: str | None) -> str | None:
    """Shapefile の属性を文字列に戻す。

    2015〜2020 の版は Shift_JIS、2025 の版は UTF-8 で、文字コードの指定が無い版もある。
    DuckDB には ISO-8859-1（1 バイトを 1 文字）として読ませ、ここで UTF-8 → Shift_JIS の順に復元する。
    """
    if value is None:
        return None
    raw = value.encode("latin-1")
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return raw.decode("cp932")


def _quote(value: str) -> str:
    """SQL の文字列リテラルにする。"""
    return "'" + value.replace("'", "''") + "'"


def _extract_shapefile(zip_path: Path, tmp_dir: Path) -> Path:
    """zip から Shapefile 一式（.shp .shx .dbf .prj .cpg）だけを取り出す。県境の Shapefile は除く。"""
    shp: list[Path] = []
    with zipfile.ZipFile(zip_path) as zf:
        for info in zf.infolist():
            name = info.filename.replace("\\", "/").rsplit("/", 1)[-1]
            if info.is_dir() or not name.endswith((".shp", ".shx", ".dbf", ".prj", ".cpg")):
                continue
            if "_prefecture." in name:
                continue
            out = tmp_dir / name
            with zf.open(info) as src, open(out, "wb") as dst:
                dst.write(src.read())
            if name.endswith(".shp"):
                shp.append(out)
    if len(shp) != 1:
        raise RuntimeError(f"{zip_path.name}: expected one shapefile, found {len(shp)}")
    return shp[0]


def _convert(
    con: duckdb.DuckDBPyConnection, shp: Path, parquet_path: Path, year: int, source: dict
) -> None:
    """Shapefile を市区町村（全国地方公共団体コード × 名称）ごとにまとめ、簡略化して Parquet に書く。

    boundary.municipalities と同じ手順（まとめる、小島を除く、全市区町村を一括で簡略化する）を、
    年ごとにここで行う。11 年分を dbt で一度に処理するとメモリが足りないため。

    2025 の版は市（N03_004）と区（N03_005）を分けて持つが、それ以前の版は N03_005 が無い。
    どちらの版かは layout（v1=N03_005 なし、v2=N03_005 あり）に残し、名称の正規化は dbt で行う。
    取得元の URL と SHA-256 を各行に持たせる（CI では過去年を取得せず、この列がカタログの raw に残る）。
    ジオメトリは WKB (BLOB) で保存する。
    """
    src = f"ST_Read('{shp.as_posix()}', open_options=['ENCODING=ISO-8859-1'])"
    columns = {r[0] for r in con.execute(f"DESCRIBE SELECT * FROM {src}").fetchall()}
    layout = "v2" if "N03_005" in columns else "v1"
    ward = "N03_005" if layout == "v2" else "NULL"
    # 属性の文字コードの復元は、重複を除いた値だけ Python で行い、SQL の対応表（MAP）で引く
    names = [
        r[0]
        for col in ("N03_001", "N03_002", "N03_003", "N03_004", ward)
        if col != "NULL"
        for r in con.execute(f"SELECT DISTINCT {col} FROM {src} WHERE {col} IS NOT NULL").fetchall()
    ]
    pairs = {n: _decode(n) for n in set(names)}
    fix = f"MAP([{', '.join(map(_quote, pairs))}], [{', '.join(_quote(v) for v in pairs.values())}])"
    tmp_path = parquet_path.with_suffix(".parquet.tmp")
    key = "lg_code, n03_001, n03_002, n03_003, n03_004, n03_005"
    # 1. 市区町村（コード × 名称）ごとにまとめる。所属未定地（境界が確定していない水域）は除く
    con.execute(
        f"""
        CREATE OR REPLACE TEMP TABLE merged AS
        SELECT
            N03_007 AS lg_code,
            {fix}[N03_001] AS n03_001,
            {fix}[N03_002] AS n03_002,
            {fix}[N03_003] AS n03_003,
            {fix}[N03_004] AS n03_004,
            {fix}[{ward}] AS n03_005,
            ST_Union_Agg(ST_MakeValid(geom)) AS geometry
        FROM {src}
        WHERE N03_007 IS NOT NULL
          AND {fix}[N03_004] IS DISTINCT FROM '所属未定地'
          AND {fix}[N03_003] IS DISTINCT FROM '所属未定地'
        GROUP BY N03_007, N03_001, N03_002, N03_003, N03_004, {ward}
        """
    )
    # 2. 面積5万m²未満の小島を除く
    con.execute(
        f"""
        CREATE OR REPLACE TEMP TABLE recollected AS
        SELECT {key}, ST_Union_Agg(geom) AS geometry
        FROM (
            SELECT {key}, UNNEST(ST_Dump(geometry)).geom AS geom FROM merged
        )
        WHERE ST_Area(geom) > 0.000005
        GROUP BY {key}
        """
    )
    # 3. 全市区町村を一括で coverage simplify（隣接境界の一貫性を保持）。外周も簡略化する
    #    (simplify_boundary = true)。DuckDB 2.0.1 の spatial はこの引数を省くと内部エラーで止まる
    con.execute(
        f"""
        CREATE OR REPLACE TEMP TABLE ordered AS
        SELECT *, ROW_NUMBER() OVER (ORDER BY {key}) AS rn FROM recollected
        """
    )
    con.execute(
        """
        CREATE OR REPLACE TEMP TABLE simplified AS
        SELECT rn, ST_Union_Agg(geom) AS geometry
        FROM (
            SELECT (UNNEST(ST_Dump(gc))).path[1] AS rn, (UNNEST(ST_Dump(gc))).geom AS geom
            FROM (
                SELECT ST_CoverageSimplify(ARRAY_AGG(geometry ORDER BY rn), 0.002, true) AS gc
                FROM ordered
            )
        )
        GROUP BY rn
        """
    )
    con.execute(
        f"""
        COPY (
            SELECT
                {year} AS year,
                {_quote(source['url'])} AS source_url,
                {_quote(source['sha256'])} AS source_sha256,
                '{layout}' AS layout,
                o.lg_code, o.n03_001, o.n03_002, o.n03_003, o.n03_004, o.n03_005,
                ST_AsWKB(s.geometry) AS geom
            FROM ordered o JOIN simplified s USING (rn)
            ORDER BY o.rn
        ) TO '{tmp_path.as_posix()}' (FORMAT PARQUET, COMPRESSION ZSTD)
        """
    )
    tmp_path.rename(parquet_path)


def download_administrative_boundary_history(dest_dir: str) -> None:
    """過去年の行政区域データをダウンロードし、年ごとの Parquet に変換する。

    dest_dir に <年>.parquet を書く。変換済みの年はスキップする。
    """
    if history_skipped():
        logger.info("  skip (NLFTP_SKIP_N03_HISTORY)")
        return

    dest = Path(dest_dir)
    tmp_dir = dest / "tmp"
    tmp_dir.mkdir(parents=True, exist_ok=True)

    for year in _years():
        parquet_path = dest / f"{year}.parquet"
        if parquet_path.exists():
            logger.info(f"  skip N03 {year} (already exists: {parquet_path})")
            continue

        name = _zip_name(year)
        zip_path = tmp_dir / name
        logger.info(f"  downloading N03 {year}...")
        meta = download(DATA_URL.format(year=year, name=name), zip_path)

        con = duckdb.connect()
        try:
            con.execute("INSTALL spatial; LOAD spatial;")
            shp = _extract_shapefile(zip_path, tmp_dir)
            _convert(con, shp, parquet_path, year, meta)
        finally:
            con.close()
            zip_path.unlink(missing_ok=True)
            for f in tmp_dir.iterdir():
                f.unlink()

        logger.info(f"  N03 {year} ready in {parquet_path}")
