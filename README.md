# Titanic Survival Survey

A small R analysis script that explores the built-in `Titanic` dataset and visualizes survival patterns by passenger sex and class.

## What it does

- Loads the `Titanic` dataset
- Converts aggregated counts into an expanded row-level data frame
- Prints basic survival tables for sex and class
- Creates three `ggplot2` visualizations:
  - survival proportion by sex
  - survival proportion by passenger class
  - survival proportion by class faceted by sex
- Computes survival rate by class and sex and prints the best odds of survival

## Requirements

- R (tested on R 4.x)
- `ggplot2`
- `dplyr`
- `scales` (for percentage axis formatting in plots)

## Setup

Install the required packages if you do not already have them:

```r
install.packages(c("ggplot2", "dplyr", "scales"))
```

## Usage

Run the script from R or RStudio:

```r
source("titanic_survival_survey.R")
```

Or run it from the command line:

```sh
Rscript titanic_survival_survey.R
```

## Notes

- The script uses the built-in `Titanic` dataset available in base R.
- The output includes summary tables and plots that illustrate how survival varied by sex and class.
- The printed summary highlights which passenger group had the highest survival rate.
