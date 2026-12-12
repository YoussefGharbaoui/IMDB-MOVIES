import logging
import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

log = logging.getLogger(__name__)

def extract(data_dir: Path) -> pd.DataFrame:
    files = sorted(data_dir.glob("*.csv"))
    if not files:
        raise FileNotFoundError(f"No CSV files found in the {data_dir}")
    frames = []
    for file in files:
        df = pd.read_csv(file)
        df["source_file"] = file.name
        frames.append(df)
    return pd.concat(frames,ignore_index=True)

def transform(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    df.columns = (
        df.columns.str.strip()
        .str.lower()
    )
    if "imdb_id" not in df.columns:
        raise ValueError("Missing required column: imdb_id")
    return df.dropna(subset=["imdb_id"]).drop_duplicates(subset="imdb_id")

def load(df: pd.DataFrame) -> None:
    url = URL.create(
        "mysql+pymysql",
        username=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        host=os.environ["DB_HOST"],
        port=int(os.environ["DB_PORT"]),
        database=os.environ["DB_NAME"]
    )
    engine = create_engine(url)
    df.to_sql("all_data",engine,if_exists="replace",index=False,chunksize=5000)

def main() -> None:
    logging.basicConfig(level=logging.INFO)
    load_dotenv("sql.env")
    df = transform(extract(Path(os.environ["DATA_DIR"])))
    load(df)
    log.info("Loaded %d rows", len(df))

if __name__ == "__main__":
    main()