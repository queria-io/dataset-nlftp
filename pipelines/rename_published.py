"""公開中のバージョンの isj.block_history を、作業場のカタログ（FDL_WORKING）の中で
location_reference.blocks_history に写す。初回の公開の後に消す。

location_reference.blocks_history は incremental で、表が無いと過去の版（2.6 億行）を
取り直して集計し直す（pipelines/isj.py の _block_history_built）。公開中の表は名前と
スキーマと列名が違うだけで中身は同じなので、新しい名前と列名で写して取り直しを省く。
DuckLake の ALTER はスキーマをまたげないので、CREATE TABLE AS で写す。
新しい表が既にあるか、旧い表が無ければ何もしない。
"""

import logging
import os

import duckdb

logger = logging.getLogger("pipelines")

#: 旧い列名 -> 新しい列名。並びは location_reference.blocks_history の列の並び
COLUMNS = [
    ("lg_code", "local_government_code"),
    ("prefecture_name", "prefecture"),
    ("city_name", "city_and_county"),
    ("oaza_chome_name", "larger_section_town_and_chome"),
    ("koaza_name", "small_administrative_unit"),
    ("block_number", "block_number"),
    ("first_edition_year", "first_edition_year"),
    ("last_edition_year", "last_edition_year"),
    ("is_residential_address", "is_residential_address"),
    ("lat", "latitude"),
    ("lng", "longitude"),
    ("geometry", "geometry"),
]


def _exists(con, schema: str, table: str) -> bool:
    return (
        con.execute(
            "SELECT count(*) FROM duckdb_tables() WHERE database_name = 'lake' AND schema_name = ? AND table_name = ?",
            [schema, table],
        ).fetchone()[0]
        > 0
    )


def rename_published(working: str | None = None, data_path: str | None = None) -> bool:
    """写したら True。FDL_WORKING が無い（PR のビルド確認）ときは何もしない。"""
    working = working or os.environ.get("FDL_WORKING")
    data_path = data_path or os.environ.get("FDL_DATA_PATH")
    if not working:
        return False
    from shared.scripts import fdl_read

    con = duckdb.connect()
    try:
        con.execute("INSTALL ducklake; LOAD ducklake; INSTALL spatial; LOAD spatial; INSTALL httpfs; LOAD httpfs;")
        fdl_read.refresh(con)
        escaped = working.replace("'", "''")
        options = "META_TYPE 'sqlite', DATA_INLINING_ROW_LIMIT 0"
        if data_path:
            options = f"DATA_PATH '{data_path.replace(chr(39), chr(39) * 2)}', OVERRIDE_DATA_PATH true, " + options
        con.execute(f"ATTACH 'ducklake:{escaped}' AS lake ({options})")
        if _exists(con, "location_reference", "blocks_history") or not _exists(con, "isj", "block_history"):
            return False
        select = ", ".join(f'"{old}" AS "{new}"' for old, new in COLUMNS)
        logger.info("  isj.block_history を location_reference.blocks_history に写す")
        con.execute("CREATE SCHEMA IF NOT EXISTS lake.location_reference")
        con.execute(f"CREATE TABLE lake.location_reference.blocks_history AS SELECT {select} FROM lake.isj.block_history")
        count = con.execute("SELECT count(*) FROM lake.location_reference.blocks_history").fetchone()[0]
        logger.info(f"  写した: {count} 行")
        return True
    finally:
        con.close()
