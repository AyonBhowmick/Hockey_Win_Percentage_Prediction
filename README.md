<div align="center">

# 🏒 Hockey Win Percentage Prediction

**Web-scraped hockey team performance data analysis and win percentage prediction with R**

![R](https://img.shields.io/badge/R-4.5-276DC3?logo=r&logoColor=white)
![rvest](https://img.shields.io/badge/Scraping-rvest-blue)
![ggplot2](https://img.shields.io/badge/Visualization-ggplot2-orange)
![caret](https://img.shields.io/badge/ML-caret-green)
![randomForest](https://img.shields.io/badge/Model-Random%20Forest-success)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

*Final-term project · Introduction to Data Science (Section L) · Spring 2025-26*
*American International University-Bangladesh · Group 07*

</div>

---

## 📌 Table of Contents

- [Overview](#-overview)
- [Research Questions](#-research-questions)
- [Project Pipeline](#-project-pipeline)
- [Dataset](#-dataset)
- [Exploratory Data Analysis](#-exploratory-data-analysis)
- [Modeling](#-modeling)
- [Results](#-results)
- [Key Findings](#-key-findings)
- [Repository Structure](#-repository-structure)
- [How to Run](#-how-to-run)
- [Limitations and Future Work](#-limitations-and-future-work)
- [Team](#-team)

---

## 🔍 Overview

Which statistics separate winning hockey teams from losing ones? This project scrapes **582 team-season records (1990–2011)** from [Scrape This Site](https://scrapethissite.com/pages/forms/). It then cleans and explores the data in R and trains two regression models to predict a team's **win percentage**.

| | |
|---|---|
| **Data source** | [scrapethissite.com/pages/forms](https://scrapethissite.com/pages/forms/) (6 pages, 100 rows each) |
| **Records** | 582 team-seasons, 35 teams, 1990–2011 |
| **Target** | `win_percentage` |
| **Models** | Linear Regression, Random Forest Regression (500 trees) |
| **Best model** | Random Forest: **R² = 0.984**, RMSE = 0.0142 |

---

## ❓ Research Questions

1. Which variables are most related to hockey team win percentage?
2. Does scoring more goals increase win percentage?
3. Does conceding more goals reduce team performance?
4. Can machine learning models accurately predict win percentage?
5. Which performs better: Linear Regression or Random Forest Regression?

---

## 🔄 Project Pipeline

```mermaid
flowchart LR
    A[🌐 Web Scraping<br/>rvest · 6 pages] --> B[🧹 Data Cleaning<br/>rename · types · NA → 0]
    B --> C[📊 EDA<br/>distributions · correlation · outliers]
    C --> D[⚙️ Feature Engineering<br/>total_games · performance_category]
    D --> E[✂️ Train/Test Split<br/>80:20 · seed 123]
    E --> F1[📈 Linear Regression]
    E --> F2[🌲 Random Forest]
    F1 --> G[🏆 Evaluation<br/>RMSE · MAE · R²]
    F2 --> G
```

---

## 🗂️ Dataset

| Variable | Description | Type |
|---|---|---|
| `team_name` | Name of the hockey team | Character |
| `year` | Season year | Numeric |
| `wins` | Number of wins in the season | Numeric |
| `losses` | Number of losses in the season | Numeric |
| `ot_losses` | Number of overtime losses | Numeric |
| `win_percentage` | Winning percentage of the team (**target**) | Numeric |
| `goals_for` | Total goals scored | Numeric |
| `goals_against` | Total goals conceded | Numeric |
| `goal_difference` | Goals scored minus goals conceded | Numeric |
| `total_games` | `wins + losses + ot_losses` *(engineered)* | Numeric |
| `performance_category` | High (≥ 0.55), Average, Low (< 0.45) *(engineered)* | Category |

**Summary statistics**

| Variable | Min | Median | Mean | Max |
|---|---|---|---|---|
| Win percentage | 0.119 | 0.463 | 0.459 | 0.756 |
| Goals for | 115 | 231 | 234.1 | 369 |
| Goals against | 115 | 232.5 | 234.1 | 414 |
| Goal difference | −196 | 4 | 0 | 144 |

**Data preparation:** `ot_losses` had 224 missing values in early seasons, which were replaced with 0. No duplicate rows were found.

---

## 📊 Exploratory Data Analysis

### Distributions

<table>
  <tr>
    <td><img src="project_figures/figure_win_percentage_distribution.png" alt="Win percentage distribution"></td>
    <td><img src="project_figures/figure_goals_for_distribution.png" alt="Goals for distribution"></td>
    <td><img src="project_figures/figure_goals_against_distribution.png" alt="Goals against distribution"></td>
  </tr>
  <tr>
    <td align="center"><b>Win percentage</b><br/>Roughly normal, centered near 0.46</td>
    <td align="center"><b>Goals scored</b><br/>Most teams score 200–260</td>
    <td align="center"><b>Goals conceded</b><br/>Slight right skew</td>
  </tr>
</table>

### Relationships with win percentage

<table>
  <tr>
    <td><img src="project_figures/figure_goals_for_vs_win_percentage.png" alt="Goals for vs win percentage"></td>
    <td><img src="project_figures/figure_goals_against_vs_win_percentage.png" alt="Goals against vs win percentage"></td>
    <td><img src="project_figures/figure_goal_difference_vs_win_percentage.png" alt="Goal difference vs win percentage"></td>
  </tr>
  <tr>
    <td align="center"><b>Goals scored</b><br/>r = +0.48</td>
    <td align="center"><b>Goals conceded</b><br/>r = −0.49</td>
    <td align="center"><b>Goal difference</b><br/>r = +0.89 (strongest)</td>
  </tr>
</table>

### Correlation matrix

<p align="center">
  <img src="project_figures/figure_correlation_heatmap_v2.png" alt="Correlation matrix" width="650">
</p>

### Outliers and performance categories

<table>
  <tr>
    <td><img src="project_figures/figure_boxplot_win_percentage.png" alt="Boxplot win percentage"></td>
    <td><img src="project_figures/figure_boxplot_goal_difference.png" alt="Boxplot goal difference"></td>
    <td><img src="project_figures/figure_performance_category_distribution.png" alt="Performance categories"></td>
  </tr>
  <tr>
    <td align="center"><b>Win percentage</b><br/>A few extreme seasons</td>
    <td align="center"><b>Goal difference</b><br/>Outliers kept: real team results</td>
    <td align="center"><b>Categories</b><br/>Low 249 · Average 228 · High 105</td>
  </tr>
</table>

---

## 🤖 Modeling

| Step | Detail |
|---|---|
| Features | `year`, `wins`, `losses`, `ot_losses`, `goals_for`, `goals_against`, `goal_difference`, `total_games` |
| Split | 80:20 with `caret::createDataPartition` (467 train / 115 test) |
| Model 1 | `lm()` Linear Regression: interpretable baseline |
| Model 2 | `randomForest()` with 500 trees: captures non-linear effects |
| Metrics | RMSE, MAE, R² on the test set |

<p align="center">
  <img src="project_figures/figure_train_test_split.png" alt="Train test split" width="450">
</p>

---

## 🏆 Results

| Model | RMSE ↓ | MAE ↓ | R² ↑ |
|---|---|---|---|
| Linear Regression | 0.0176 | 0.0141 | 0.969 |
| **Random Forest Regression** | **0.0142** | **0.0098** | **0.984** |

<table>
  <tr>
    <td><img src="project_figures/figure_actual_vs_predicted_linear_regression.png" alt="Actual vs predicted linear regression"></td>
    <td><img src="project_figures/figure_actual_vs_predicted_random_forest.png" alt="Actual vs predicted random forest"></td>
  </tr>
  <tr>
    <td align="center"><b>Linear Regression</b>: actual vs predicted</td>
    <td align="center"><b>Random Forest</b>: actual vs predicted</td>
  </tr>
</table>

<table>
  <tr>
    <td><img src="project_figures/figure_rmse_comparison.png" alt="RMSE comparison"></td>
    <td><img src="project_figures/figure_mae_comparison.png" alt="MAE comparison"></td>
    <td><img src="project_figures/figure_r_squared_comparison.png" alt="R-squared comparison"></td>
  </tr>
  <tr>
    <td align="center"><b>RMSE</b> (lower is better)</td>
    <td align="center"><b>MAE</b> (lower is better)</td>
    <td align="center"><b>R²</b> (higher is better)</td>
  </tr>
</table>

### Feature importance (Random Forest)

<p align="center">
  <img src="project_figures/figure_feature_importance_random_forest.png" alt="Feature importance" width="650">
</p>

`wins`, `goal_difference` and `losses` are the most important predictors. `year` and `ot_losses` contribute the least.

---

## 💡 Key Findings

- ✅ **Goal difference is the strongest single indicator** of success (r = 0.89). Winning teams outscore their opponents, not just score a lot.
- ✅ **Scoring helps and conceding hurts** almost equally (r = +0.48 vs −0.49).
- ✅ **Random Forest beat Linear Regression** on every metric. It cut MAE by about 31%.
- ⚠️ **High R² comes partly from `wins` and `losses`**, because win percentage is calculated from them. A model using only goal statistics would be a stricter test.

---

## 📁 Repository Structure

```
Hockey_Win_Percentage_Prediction/
├── hockey_analysis.R                          # Full R code: scraping → EDA → modeling
├── hockey_team_performance_data_raw.csv       # Raw scraped data
├── hockey_team_performance_data_final.csv     # Cleaned data
├── hockey_team_performance_preprocessed.csv   # With engineered features
├── hockey_model_data.csv                      # Numeric modeling dataset
├── model_comparison_results.csv               # RMSE, MAE, R² of both models
├── project_figures/                           # All charts (21 PNG files)
├── Final PROJECT_formatted.docx               # Final report (Word)
└── FINAL TERM PROJECT GROUP_7_.pdf            # Submitted report (PDF)
```

---

## ▶️ How to Run

1. Install **R (≥ 4.5)** and **RStudio**.
2. Install the required packages:
   ```r
   install.packages(c("rvest", "dplyr", "ggplot2", "caret", "randomForest", "corrplot"))
   ```
3. Clone the repository:
   ```bash
   git clone https://github.com/AyonBhowmick/Hockey_Win_Percentage_Prediction.git
   ```
4. Open `hockey_analysis.R` in RStudio, set the working directory to the project folder and run the script. It scrapes the data, writes the CSV files and saves the figures to `project_figures/`.

---

## 🚧 Limitations and Future Work

**Limitations**
- Team-level statistics only: no player data, injuries, coaching or budget information.
- Data covers 1990–2011 only.
- Ties are not recorded in the source, so `total_games` undercounts games in older seasons.

**Future work**
- Add recent seasons and player-level data.
- Try Gradient Boosting, XGBoost and neural networks.
- Use cross-validation and hyperparameter tuning.
- Predict from goal statistics only to avoid target leakage.

---

## 👥 Team

| Name | Student ID | Program |
|---|---|---|
| Ayon Kumar Bhowmick Ovi | 23-51050-1 | CSE |
| Sumiya Haider Risa | 23-50860-1 | CSE |
| Dipu Roy | 23-50420-1 | CSE |

**Course teacher:** Kamrun Naher Koli, Lecturer, American International University-Bangladesh

---

<div align="center">

⭐ If you found this project useful, consider giving it a star!

</div>
