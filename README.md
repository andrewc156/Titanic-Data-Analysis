# Titanic Data Analysis

This repository contains an R-based exploratory data analysis project using Titanic passenger data. The project summarizes passenger characteristics, survival outcomes, class distributions, age patterns, ticket prices, and relationships between variables such as class, age, fare, and survival status.

## Project Overview

The goal of this project is to analyze Titanic passenger data using descriptive statistics, frequency tables, proportions, contingency tables, and visualizations. The analysis explores patterns in survival based on passenger class, age, gender grouping, and fare paid.

The project was completed in R and uses `ggplot2` for data visualization.

## Repository Structure

```text
Titanic-Data-Analysis/
│
├── chincea_andrew_rproject.pdf
│   └── Final written project/report
│
└── rProject/
    ├── chincea_andrew_rproject.r
    │   └── Main R script for the analysis
    │
    ├── titanic_data.csv
    │   └── Original Titanic dataset
    │
    ├── chincea_andrew_titanic_data_modified.csv
    │   └── Modified dataset with added variables
    │
    ├── rProject.Rproj
    │   └── RStudio project file
    │
    ├── images/
    │   └── Saved visualizations from the analysis
    │
    ├── STAT 3010 R Project Instructions Spring 2022.docx
    │   └── Project instructions
    │
    └── R Project Rubric.xlsx
        └── Project grading rubric
```

## Topics Analyzed

This project includes analysis of:

* Total number of passengers in the dataset
* Survival counts and survival proportions
* Passenger class frequency and proportions
* Men, women, and children groupings
* Crew and passenger department categories
* Age distribution and summary statistics
* Ticket price distribution and summary statistics
* Survival differences by passenger class
* Survival differences by men, women, and children categories
* Age differences by survival status
* Ticket price differences by survival status
* Correlation between age and ticket price
* Creation of new variables for passenger class and age category

## Tools Used

* R
* RStudio
* `ggplot2`
* CSV data files
* Descriptive statistics
* Data visualization

## How to Run the Project

1. Clone this repository:

```bash
git clone https://github.com/andrewc156/Titanic-Data-Analysis.git
```

2. Open the project folder in RStudio.

3. Open the RStudio project file:

```text
rProject/rProject.Rproj
```

4. Make sure the working directory is set to the `rProject` folder.

5. Run the main R script:

```r
source("chincea_andrew_rproject.r")
```

The script reads the Titanic dataset, performs the analysis, creates tables and visualizations, adds new variables, and exports a modified dataset.

## Main Files

### `chincea_andrew_rproject.r`

This is the main R script. It loads the dataset, performs statistical summaries, creates visualizations, builds contingency tables, and creates new variables such as `PassengerClass` and `AgeCategory`.

### `titanic_data.csv`

This is the original dataset used for the analysis.

### `chincea_andrew_titanic_data_modified.csv`

This file contains the modified version of the Titanic dataset, including additional variables created during the analysis.

### `chincea_andrew_rproject.pdf`

This is the final report version of the project.

### `images/`

This folder contains saved charts and visualizations, including survival counts, class distributions, age plots, ticket price plots, and survival comparison charts.

## Example Visualizations

The project includes visualizations such as:

* Survival count bar chart
* Survival proportion chart
* Passenger class count chart
* Passenger class proportion chart
* Men, women, and children distribution charts
* Age histogram and boxplot
* Ticket price histogram and boxplot
* Survival by class stacked bar chart
* Survival by men, women, and children stacked bar chart
* Age by survival boxplots and histograms
* Ticket price by survival boxplots and histograms
* Age vs. ticket price scatterplot

## Purpose

This project demonstrates basic data analysis skills in R, including importing data, cleaning and modifying variables, creating summary statistics, building tables, visualizing distributions, and comparing survival patterns across different passenger groups.

## Author

Andrew Chincea
