# IMDb Movies: Which 100 Movies Should We License?

![CI](https://github.com/YoussefGharbaoui/IMDB-MOVIES/actions/workflows/ci.yml/badge.svg)

> **We are a new streaming platform with a limited budget. We can license only 100 movies for launch. Which 100 should we pick, and why?**

An end-to-end data project: a reproducible **ingestion pipeline** (CSV → MySQL) followed by an **analysis** that ends in a business recommendation.

---

## Business Questions

1. **Quality:** which movies are rated highly *and* have enough votes to trust the rating?
2. **Genres:** which genres combine good ratings with strong audience interest?
3. **Era:** how should we balance recent releases and classics?
4. **Diversity:** does the list over-rely on one genre, language or decade?
5. **Recommendation:** what are the final 100 movies, and what are the limits of the method?

## Approach

Ranking by average rating alone is misleading: a 9.5 from 20 votes should not beat an 8.6 from 500,000 votes. This project ranks movies with a **weighted rating**:

```
score = (v / (v + m)) * R + (m / (v + m)) * C
```

| Symbol | Meaning |
|---|---|
| `R` | the movie's average rating |
| `v` | the movie's number of votes |
| `C` | the mean rating across all movies |
| `m` | minimum votes threshold (a documented choice) |

The final list is then checked for diversity (genre, language, decade) and tested for **sensitivity**: how much does the top 100 change when `m` changes?

## Project Status

- [x] Repository structure, CI workflow and tests
- [x] Ingestion pipeline (CSV → MySQL)
- [ ] Data quality checks and EDA
- [ ] Cleaning and preprocessing (every decision documented)
- [ ] Weighted-rating analysis
- [ ] Charts and conclusions
- [ ] Final top-100 recommendation and limitations
- [ ] Stretch goal: "if you liked X, watch Y" recommender

## Tech Stack

- **Python:** pandas, SQLAlchemy, PyMySQL
- **Database:** MySQL
- **Analysis:** Jupyter notebooks, matplotlib / seaborn
- **Quality:** pytest, GitHub Actions

## Project Structure

```
IMDB MOVIES/
├── .github/workflows/ci.yml   # automatic tests on every push
├── data/
│   ├── data dictionary/       # column descriptions
│   └── sample/                # small sample (full data is not committed)
├── notebooks/
│   └── EDA.ipynb              # exploration and analysis
├── source/
│   ├── __init__.py
│   └── data_ingestion.py      # extract, transform, load
├── tests/
│   └── test_pipeline.py
├── .env.example               # template for your local settings
├── requirements.txt
└── readme.md
```

## Getting Started

### 1. Clone and install

```bash
git clone https://github.com/YoussefGharbaoui/IMDB-MOVIES.git
cd IMDB-MOVIES

python -m venv .venv
# Windows PowerShell:
.venv\Scripts\Activate.ps1
# macOS / Linux:
# source .venv/bin/activate

python -m pip install -r requirements.txt
```

### 2. Get the data

The full dataset is **not** stored in this repository (size and license).
Download it from: `<add dataset link here>` and place the CSV files in a folder such as `data/separated data/`.

A small sample is available in `data/sample/` to try the pipeline.

### 3. Configure your database

Create an empty database in MySQL:

```sql
CREATE DATABASE imdb_movies CHARACTER SET utf8mb4;
```

Copy the template and fill in your values:

```bash
cp .env.example .env      # on Windows: copy .env.example .env
```

| Variable | Description |
|---|---|
| `DB_USER` | MySQL user |
| `DB_PASSWORD` | MySQL password |
| `DB_HOST` | usually `localhost` |
| `DB_PORT` | usually `3306` |
| `DB_NAME` | `imdb_movies` |
| `DATA_DIR` | folder containing the CSV files |

`.env` is ignored by Git, so your password is never published.

### 4. Run the pipeline

```bash
python -m source.data_ingestion
```

This reads every CSV in `DATA_DIR`, standardizes column names, removes rows without an `imdb_id` and duplicate IDs, and loads everything into the `all_data` table.

### 5. Explore

Open `notebooks/EDA.ipynb` and run the cells from the top.

### 6. Run the tests

```bash
python -m pytest
```

## Data

| | |
|---|---|
| **Source** | `<add source and link>` |
| **Content** | `<number of movies, years covered, main columns>` |
| **Dictionary** | `data/data dictionary/data_dictionary.csv` |

## Key Findings

*To be completed after the analysis.*

## Limitations

*To be completed. Points to consider: rating bias of online voters, fewer votes for older movies, missing licensing cost data.*

## Author

**Youssef Gharbaoui**: Data Analysis & AI student, OFPPT ISMO, Tetouan, Morocco.
[GitHub](https://github.com/YoussefGharbaoui)