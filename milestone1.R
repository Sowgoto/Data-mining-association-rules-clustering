# Task 1(b): Pre-processing for Apriori Algorithm
# Load required libraries
library(arules)
library(dplyr)
# Load the dataset

# Set working directory to the location of the dataset
setwd("C:/Users/USER/Documents/project2_milestone1")

# Load data
data <- read.csv("house-votes-84.data", header = FALSE, stringsAsFactors = FALSE)
dim(data)  # Check dimensions
# print the first few rows of the dataset
cat("First few rows of the dataset:\n")
head(data) 

# Assign column names
col_names <- c(
  "Class",
  "handicapped_infants",
  "water_project_cost_sharing",
  "adoption_of_budget_resolution",
  "physician_fee_freeze",
  "el_salvador_aid",
  "religious_groups_in_schools",
  "anti_satellite_test_ban",
  "aid_to_nicaraguan_contras",
  "mx_missile",
  "immigration",
  "synfuels_corporation_cutback",
  "education_spending",
  "superfund_right_to_sue",
  "crime",
  "duty_free_exports",
  "export_administration_act_south_africa"
)
colnames(data) <- col_names

# Handle missing values
# Replace "?" with "unknown"
data[data == "?"] <- "unknown"

# Check for missing values after cleaning
sum(data == "?")      
sum(data == "unknown")  # count of replaced values

# Convert all columns to factors
data <- data %>%
  mutate(across(everything(), as.factor))
# Convert to "item format" for Apriori algorithm
# Create item labels: attribute=value
data_items <- data

for (col in colnames(data_items)) {
  data_items[[col]] <- paste(col, data_items[[col]], sep = "_")
}

# Convert back to factors
data_items <- data_items %>%
  mutate(across(everything(), as.factor))

# Convert to transactions
transactions_data <- as(data_items, "transactions")
# Inspect transactions
# print summary of transactions 
cat("Summary of transactions:\n")
summary(transactions_data)
inspect(transactions_data[1:5])

# Task 2(a): Generate the top 20 rules by rule Lift and with a Confidence value of 0.9 or greater
# Generate rules with minimum support 0.1 and confidence 0.9
rules <- apriori(
  transactions_data,
  parameter = list(supp = 0.1, conf = 0.9, target = "rules")
)

# Sort rules by lift in descending order
rules_sorted <- sort(rules, by = "lift", decreasing = TRUE)

# Select the top 20 rules
top20_rules <- head(rules_sorted, 20)

# Inspect the top 20 rules
cat("Top 20 rules sorted by Lift:\n")
inspect(top20_rules)


# Task 3(a): Identify and remove redundant rules
# Identify redundant rules
redundant_indices <- which(is.redundant(rules))

# Extract redundant rules
redundant_rules <- rules[redundant_indices]

# Remove redundant rules from the original set
rules_pruned <- rules[-redundant_indices]

# Inspect redundant rules
cat("Redundant rules identified:\n")
inspect(redundant_rules)

# Inspect pruned rules
cat("Rules after removing redundancy:\n")
inspect(rules_pruned)