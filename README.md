# Data Mining Project: Association Rule Mining and Clustering

## Overview

This project applies data mining techniques to two different datasets. The first milestone focuses on association rule mining using the House Votes dataset and the Apriori algorithm. The second milestone focuses on clustering analysis using the Obesity dataset and K-Means clustering.

The project demonstrates data preprocessing, transactional data transformation, association rule generation, redundant rule removal, K-Means clustering, silhouette-based model evaluation, optimal cluster selection, and cluster interpretation.

## Milestone 1: Association Rule Mining

Milestone 1 uses the House Votes dataset to generate association rules using the Apriori algorithm.

### Main Tasks

- Preprocess the House Votes dataset
- Replace missing values marked as `?` with `unknown`
- Convert categorical values into item format
- Convert the dataset into transactions
- Generate association rules using Apriori
- Select the top 20 rules by lift with confidence of 0.9 or greater
- Identify and remove redundant rules

### Methods Used

- Apriori algorithm
- Association rule mining
- Support
- Confidence
- Lift
- Redundant rule pruning

## Milestone 2: K-Means Clustering

Milestone 2 uses the Obesity dataset to perform K-Means clustering and evaluate cluster quality.

### Main Tasks

- Preprocess the Obesity dataset
- Convert categorical variables into numeric format
- Check for missing values
- Scale numerical features
- Apply K-Means clustering with K = 2
- Evaluate clusters using silhouette analysis
- Identify the optimal number of clusters
- Visualize cluster structure
- Interpret feature contributions for each cluster

### Methods Used

- K-Means clustering
- Silhouette analysis
- Feature scaling
- Cluster visualization
- Feature contribution analysis

## Technologies Used

- R
- arules
- dplyr
- tidyverse
- cluster
- factoextra
- ggplot2

## Repository Structure

```text
project2-data-mining-apriori-kmeans/
│
├── README.md
│
├── code/
│   ├── milestone1.R
│   └── milestone2_kmeans_clustering.R
│
├── data/
│   ├── house-votes-84.data
│   └── Obesity.csv
│
└── reports/
    ├── Project2_Milestone1.pdf
    └── Milestone2_report.pdf
```

## Requirements

Install the required R packages:

```r
install.packages("arules")
install.packages("dplyr")
install.packages("tidyverse")
install.packages("cluster")
install.packages("factoextra")
install.packages("ggplot2")
```

## How to Run

Open RStudio or an R terminal.

Run Milestone 1:

```r
source("code/milestone1.R")
```

Run Milestone 2:

```r
source("code/milestone2_kmeans_clustering.R")
```

Make sure the dataset files are available in the correct folder before running the code.

## Important Note

The original R scripts may contain local file paths such as:

```r
setwd("C:/Users/USER/Documents/project2_milestone1")
```

Before running the project on another computer, update the working directory or remove the `setwd()` line and use relative paths.

For example:

```r
data <- read.csv("data/house-votes-84.data", header = FALSE, stringsAsFactors = FALSE)
```

and

```r
data <- read.csv("data/Obesity.csv")
```

## Results Summary

In Milestone 1, association rules showed strong relationships between voting patterns and political party affiliation. High-confidence rules indicated that members of the same party often shared similar voting behavior on key issues.

In Milestone 2, K-Means clustering was applied to the Obesity dataset. Silhouette analysis was used to compare different values of K, and the optimal number of clusters was identified. Feature contribution analysis showed that variables such as weight, obesity level, physical activity, and lifestyle habits helped distinguish the clusters.

## Reports

The full project reports are included in the `reports/` folder.

## Disclaimer

This project is for academic and educational purposes only. It was completed as part of a data mining coursework project.

## Author

Sowgoto Raha Sunny  
M.S. in Cybersecurity  
University of North Texas
