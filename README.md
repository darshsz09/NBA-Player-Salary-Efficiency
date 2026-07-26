# NBA Player Salary Efficiency & Team Optimization

## Overview

This project analyzes NBA player and team performance to identify undervalued players, evaluate salary efficiency, and support data-driven roster optimization. Using statistical analysis and data visualization techniques in R, the project integrates multiple NBA datasets to uncover insights into player value, team spending efficiency, and performance trends.

The project demonstrates data cleaning, feature engineering, exploratory data analysis (EDA), statistical modeling, and business intelligence techniques applicable to sports analytics and decision-making.

---

## Objectives

- Analyze NBA player performance and salary data.
- Identify undervalued and overvalued players.
- Measure salary efficiency across teams.
- Generate insights to support roster optimization.
- Present findings through visualizations and a scientific report.

---

## Technologies Used

- R
- tidyverse
- dplyr
- ggplot2
- readr
- stringr
- Quarto (.qmd)
- HTML Reports

---

## Project Structure

```
nba-player-salary-efficiency-analysis
│
├── data/                     # Raw datasets
├── figs/                     # Generated figures
├── img/                      # Images used in report
├── out/                      # Output datasets
├── funs/                     # Helper functions
├── analysis_code_files/      # Supporting analysis files
├── scientific_report_files/  # Report assets
├── nba_salary_analysis.R
├── nba_salary_analysis.qmd
├── nba_salary_analysis_report.html
└── README.md
```

---

## Key Features

- Data cleaning and preprocessing
- Player salary efficiency analysis
- Team performance evaluation
- Feature engineering
- Statistical analysis
- Interactive visualizations
- Scientific report generation

---

## Methodology

1. Import and clean multiple NBA datasets.
2. Merge player, salary, and team information.
3. Perform exploratory data analysis.
4. Engineer performance and salary efficiency metrics.
5. Compare player value across teams.
6. Generate visualizations and insights.
7. Produce a scientific report summarizing findings.

---

## Results

The analysis provides insights into:

- High-performing players with relatively low salaries.
- Players whose salaries exceed on-court performance.
- Team spending efficiency.
- Relationships between salary and performance metrics.
- Data-driven recommendations for roster optimization.

---

## Skills Demonstrated

- Sports Analytics
- Data Cleaning
- Data Wrangling
- Statistical Analysis
- Data Visualization
- Feature Engineering
- Business Intelligence
- Report Automation
- R Programming

---

## Installation

Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/nba-player-salary-efficiency-analysis.git
```

Open the project in RStudio.

Install the required packages.

```r
install.packages(c(
  "tidyverse",
  "dplyr",
  "ggplot2",
  "readr",
  "stringr"
))
```

Run

```r
source("nba_salary_analysis.R")
```

or render

```bash
quarto render nba_salary_analysis.qmd
```

---

## Future Improvements

- Predict player salaries using Machine Learning.
- Player clustering based on playing style.
- Interactive Shiny dashboard.
- Team salary cap optimization.
- Trade recommendation engine.
- Advanced player similarity analysis.

---

## Author

**Darshan Zambad**

Master of Data Science (Sports Analytics)

University of Canberra

LinkedIn: *(Add your profile)*

GitHub: *(Add your GitHub profile)*

---

## License

This project is released under the MIT License.
