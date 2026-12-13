# IMDb Movies Analysis

![CI](https://github.com/YoussefGharbaoui/IMDB-MOVIES/actions/workflows/ci.yml/badge.svg)

## About the Project

This project analyzes IMDb movie data to answer a business question:

> **We are a new streaming platform with a limited budget. We can license only 100 movies for launch. Which 100 should we pick, and why?**

It combines several CSV datasets into a MySQL database, explores and cleans the data, and uses the results to recommend a final list of 100 movies.

## Goals

- **Quality:** find movies that are rated highly and have enough votes to trust the rating
- **Genres:** identify the genres that combine good ratings with strong audience interest
- **Era:** balance recent releases and classics
- **Diversity:** avoid relying too much on one genre, language or decade
- **Recommendation:** propose the final 100 movies and explain the limits of the method

## Tech Stack

Python (pandas, SQLAlchemy), MySQL, Jupyter Notebook, pytest, GitHub Actions

## Author

- **Youssef Gharbaoui**, Data Analysis & AI student
- **Ziyad Damgui**, Data Analysis & AI student
