import pandas as pd
import os
import json
from pathlib import Path
from sqlalchemy import create_engine

# =========================
# 1. LOAD SETTINGS.JSON
# =========================
settings_path = Path(__file__).resolve().parents[1] / ".vscode" / "settings.json"

if not settings_path.exists():
    raise FileNotFoundError(f"❌ settings.json not found: {settings_path}")

with open(settings_path, "r") as f:
    settings = json.load(f)

# lấy connection đầu tiên
conn = settings["sqltools.connections"][0]

db_user = conn["username"]
db_password = conn["password"]
db_host = conn.get("server", "localhost")
db_port = conn.get("port", 5432)
db_name = conn["database"]

# debug
print("DB_USER:", db_user)
print("DB_HOST:", db_host)
print("DB_PORT:", db_port)
print("DB_NAME:", db_name)

# =========================
# 2. CREATE DB ENGINE
# =========================
engine = create_engine(
    f"postgresql://{db_user}:{db_password}@{db_host}:{db_port}/{db_name}"
)

# =========================
# 3. DATA FOLDER
# =========================
DATA_FOLDER = Path(__file__).resolve().parents[1] / "data"

# =========================
# 4. LOAD FUNCTION
# =========================
def load_all_csv():
    print("\n🚀 START LOADING CSV TO POSTGRES...\n")

    if not DATA_FOLDER.exists():
        raise FileNotFoundError(f"Data folder not found: {DATA_FOLDER}")

    files = [f for f in os.listdir(DATA_FOLDER) if f.endswith(".csv")]

    if len(files) == 0:
        print("⚠️ No CSV files found in data folder")
        return

    for file in files:
        path = DATA_FOLDER / file
        table_name = file.replace(".csv", "").lower()

        print(f"📥 Loading {file} → table: {table_name}")

        try:
            df = pd.read_csv(path)

            # cleanup column names
            df.columns = [c.lower().strip() for c in df.columns]

            df.to_sql(
                table_name,
                engine,
                if_exists="replace",
                index=False
            )

            print(f"✅ Done: {table_name} ({len(df)} rows)\n")

        except Exception as e:
            print(f"❌ Error loading {file}: {e}\n")

    print("🎯 ALL DATA LOADED SUCCESSFULLY")

# =========================
# 5. RUN
# =========================
if __name__ == "__main__":
    load_all_csv()