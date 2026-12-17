# IMDb Movie Recommender

> **Business question:** When a user likes a movie, which 10 movies should the platform recommend next?

**Status:** in progress. The data pipeline is in place; the recommender is the next step.

## Why this question

A streaming platform wants users to find their next movie quickly. This project suggests similar titles from the movie's own characteristics (content-based filtering), so it needs no user viewing history.

## Data

- Several IMDb movie CSV files, combined into one MySQL table: `imdb_movies.all_data`
- About 107,000 movies
- About 11,000 movies have no IMDb rating

## Pipeline

1. **Extract:** read the CSV files
2. **Transform:** clean and combine them
3. **Load:** write the result to MySQL
4. **Explore:** exploratory data analysis in Python notebooks
5. **Recommend:** build and check the recommender *(planned)*

The project also uses GitHub Actions for continuous integration and pytest for testing.

## Recommendation approach (planned)

1. Clean the text features, such as genres and directors (plus actors or plot summaries if available).
2. Combine them into one text field per movie.
3. Vectorize the text with TF-IDF.
4. Compare the chosen movie with all others using cosine similarity, one movie at a time to limit memory use.
5. Re-rank the closest matches using rating and number of votes.
6. Return the top 10, excluding the chosen movie.

## Data decisions

**Missing ratings are not imputed.** A 5-fold cross-validation using votes, release year and runtime gave:

| Model | Mean absolute error |
|---|---|
| Median baseline | 0.867 |
| HistGradientBoostingRegressor | 0.758 |

The improvement (about 13%) is too small to replace real ratings with predictions.

**Unknown values are not guessed.** For example, a missing director should stay marked as unknown and be ignored when comparing movies.

## Evaluation and limitations

- There is no user data, so we cannot measure whether people like the recommendations.
- Checks will include genre and director overlap, plus manual review of example results.
- Recommendations depend on how complete each movie's information is.
- Content-based filtering tends to suggest very similar movies, with little surprise.

## How to run

Requirements: Python, a MySQL server, and the source CSV files.

```bash
git clone https://github.com/YoussefGharbaoui/IMDB-MOVIES
cd IMDB-MOVIES
pip install -r requirements.txt
python data_ingestion.py
pytest
```

## Tools

Python, pandas, scikit-learn, MySQL, pytest, GitHub Actions