"""取得したファイルの記録 (source_file) を Parquet に書く。

1 行が 1 つの取得ファイル。download() が返す行に、掲載ページの URL (page_url) と、
そのファイルから作った手元のファイル (paths) を足して書く。dbt の raw が読み、
各テーブルの行の source_path を paths と突き合わせて source_sha256 を付ける。

記録は取得先のフォルダごとに source_file.parquet に置く。展開済みのファイルとその記録の
両方があって取得をスキップした回は、前回の記録がそのまま残る。新しい行と URL か paths が重なる
前回の行は置き換える。取得の前に forget で古い行を外しておくと、途中で止まっても古い sha256 が
新しいファイルに付かない。
"""

import json
from pathlib import Path

import duckdb

COLUMNS = {
    "url": "VARCHAR",
    "page_url": "VARCHAR",
    "sha256": "VARCHAR",
    "bytes": "BIGINT",
    "media_type": "VARCHAR",
    "retrieved_at": "VARCHAR",
    "etag": "VARCHAR",
    "last_modified": "VARCHAR",
    "paths": "VARCHAR[]",
}

FILE_NAME = "source_file.parquet"


def _quote(path: Path) -> str:
    return "'" + str(path).replace("'", "''") + "'"


def _read(path: Path) -> list[dict]:
    if not path.exists():
        return []
    con = duckdb.connect()
    try:
        cursor = con.execute(f"select * from read_parquet({_quote(path)})")
        names = [d[0] for d in cursor.description]
        return [dict(zip(names, row)) for row in cursor.fetchall()]
    finally:
        con.close()


def _write(path: Path, rows: list[dict]) -> None:
    lines = path.with_suffix(".jsonl")
    lines.write_text("".join(json.dumps({c: r.get(c) for c in COLUMNS}, ensure_ascii=False) + "\n" for r in rows))
    con = duckdb.connect()
    try:
        con.execute(
            f"copy (select * from read_json({_quote(lines)}, format = 'newline_delimited', columns = {COLUMNS}) "
            f"order by url) to {_quote(path)}"
        )
    finally:
        con.close()
        lines.unlink()


def _overlaps(row: dict, urls: set[str], paths: set[str]) -> bool:
    return row["url"] in urls or bool(paths & set(row.get("paths") or []))


def record(dest: Path, rows: list[dict]) -> None:
    """dest/source_file.parquet に rows を書く。前回の記録のうち URL か paths が重なる行は置き換える。"""
    path = dest / FILE_NAME
    urls = {r["url"] for r in rows}
    paths = {p for r in rows for p in r["paths"]}
    kept = [r for r in _read(path) if not _overlaps(r, urls, paths)]
    _write(path, kept + rows)


def forget(dest: Path, paths: list[Path]) -> None:
    """paths のどれかを作った前回の記録を外す。取得の前に呼ぶ。"""
    path = dest / FILE_NAME
    previous = _read(path)
    kept = [r for r in previous if not _overlaps(r, set(), {str(p) for p in paths})]
    if len(kept) != len(previous):
        _write(path, kept)


def recorded(dest: Path, paths: list[Path]) -> bool:
    """paths のすべてが dest/source_file.parquet のどれかの行の paths にあれば True。"""
    known = {p for r in _read(dest / FILE_NAME) for p in (r.get("paths") or [])}
    return all(str(p) in known for p in paths)
