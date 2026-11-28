# Web-Scraped Hockey Team Performance Data Analysis and Win Percentage Prediction

Final-term project for **Introduction to Data Science** (Section L, Spring 2025-26), American International University-Bangladesh. Group 07.

## Overview

Hockey team season statistics were scraped from [Scrape This Site](https://scrapethissite.com/pages/forms/), cleaned and explored in R. Two regression models were then trained to predict team win percentage.

- **Data:** 582 team-season records (1990–2011), 9 variables
- **Target:** `win_percentage`
- **Models:** Linear Regression and Random Forest Regression (500 trees)
- **Split:** 80:20 train-test (`set.seed(123)`)

## Results

| Model | RMSE | MAE | R² |
|---|---|---|---|
| Linear Regression | 0.0176 | 0.0141 | 0.969 |
| Random Forest Regression | 0.0142 | 0.0098 | 0.984 |

Random Forest Regression performed better on all three metrics.

## Repository contents

| File / folder | Description |
|---|---|
| `hockey_analysis.R` | Full R code: web scraping, cleaning, EDA, preprocessing, modeling and evaluation |
| `hockey_team_performance_data_raw.csv` | Raw scraped dataset |
| `hockey_team_performance_data_final.csv` | Cleaned dataset |
| `hockey_team_performance_preprocessed.csv` | Dataset with engineered features (`total_games`, `performance_category`) |
| `hockey_model_data.csv` | Numeric dataset used for modeling |
| `model_comparison_results.csv` | RMSE, MAE and R² of both models |
| `project_figures/` | All charts used in the report |
| `Final PROJECT_formatted.docx` | Final project report |
| `FINAL TERM PROJECT GROUP_7_.pdf` | Submitted PDF version of the report |

## How to run

1. Install R (4.5 or later) and RStudio.
2. Install the packages:
   ```r
   install.packages(c("rvest", "dplyr", "ggplot2", "caret", "randomForest", "corrplot"))
   ```
3. Open `hockey_analysis.R` and run it from this folder. The script scrapes the data, writes the CSV files and saves figures to `project_figures/`.

## Group members

| Name | ID |
|---|---|
| Ayon Kumar Bhowmick Ovi | 23-51050-1 |
| Sumiya Haider Risa | 23-50860-1 |
| Dipu Roy | 23-50420-1 |

Course teacher: Kamrun Naher Koli
