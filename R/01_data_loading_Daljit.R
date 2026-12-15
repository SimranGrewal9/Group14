
# ---------------------------------------------------------
# Load the required library
# ---------------------------------------------------------

# Load readr package to read CSV files into R.
library(readr)


# ---------------------------------------------------------
# Import the shopping customer dataset
# ---------------------------------------------------------

# Import the updated Shopping Customer Data CSV file
# from the data folder.
shopping_data <- read_csv("./data/Shopping_CustomerData.csv") #updated dataset path - 09/12

# Create a working copy of the imported dataset.
df<-shopping_data


# ---------------------------------------------------------
# Rename dataset columns
# ---------------------------------------------------------

# Rename the first column as ID for customer identification.
names(df)[1] <- "ID"

# Rename the second column as Gender.
names(df)[2] <- "Gender"

# Rename the third column as Age.
names(df)[3] <- "Age"

# Rename the fourth column as City.
names(df)[4] <- "City"

# Rename the fifth column as Income.
names(df)[5] <- "Income"

# Open the dataset in RStudio to inspect the data.
View(df)


# ---------------------------------------------------------
# Remove unnecessary or duplicate information
# ---------------------------------------------------------

# On assessing the dataset, CustomerCityID provides
# duplicate information about the City column.
# Therefore, column 8 is removed to avoid redundant data.
df <- df[, -8] 


# ---------------------------------------------------------
# Check for missing and null values
# ---------------------------------------------------------

# Check every column for missing values.
# This includes NA values, empty strings and cells
# containing only whitespace.

missing_summary <- data.frame(
  Column = names(df),
  Missing_Count = sapply(df, function(x) {
    sum(is.na(x) | trimws(as.character(x)) == "")
  })
)


# ---------------------------------------------------------
# Calculate missing value percentages
# ---------------------------------------------------------

# Calculate the percentage of missing values in each column.
# The results are rounded to two decimal places.

missing_summary$Missing_Percentage <- round(
  (missing_summary$Missing_Count / nrow(df)) * 100, 2
)


# ---------------------------------------------------------
# Display missing value information
# ---------------------------------------------------------

# Print the summary showing the number and percentage
# of missing values for each column.
print(missing_summary)


# ---------------------------------------------------------
# Create the common cleaned dataset
# ---------------------------------------------------------

# Create a separate copy of the dataset for further
# data cleaning, processing and analysis.
df_clean <- df


# ---------------------------------------------------------
# Display the cleaned dataset
# ---------------------------------------------------------

# Print the dataset to check its contents after
# renaming columns and removing the unnecessary column.
print(df_clean)
