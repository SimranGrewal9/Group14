Group14 – Customer Shopping Data Analysis

RESEARCH QUESTION (RQ)
Is there a difference in the mean spending of customers among five major metropolitan cities in India—Bengaluru, Chennai, Delhi, Kolkata and Mumbai?

OVERVIEW
Our project focuses on analysing customer shopping data using R. The aim is to explore customer characteristics and shopping behaviour through data cleaning, descriptive statistics, cross-tabulation, visualisation and statistical hypothesis testing. We analyze how customer demographics, income, credit scores and spending scores vary from city to city.

DATASET 
The project uses the Shopping_CustomerData.csv dataset.
Dataset: Shopping_CustomerData.csv
The dataset contains customer information, including CustomerID, Gender, Age, City, Annual income, Credit score,Spending score and Customer City ID. After the irrelevant fields are removed, the data is loaded and prepared in R for analysis.

STRUCTURE 
The repository is organised as follows:

Group14/
│
├── data/
│   └── Shopping_CustomerData.csv
│
├── R/
│   ├── 01_data_loading_Daljit.R
│   ├── 02_descriptive_stats_Simrandeep.R
│   ├── 03_cross_tabulation_compute_Devika.R
│   ├── 04_test_and_analysis_Harsh.R
│   └── 05_box_plot_Rohan.R
│
├── plots/
│   ├── histogram.png
│   └── boxplot.png
│
├── main.R
├── Group14.Rproj
├── .gitignore
└── README.md

DATA ANALYSIS WORKFLOW 
The project is divided into five main stages.

1. Data Loading and Cleaning – Daljit
   
Data loading and cleaning prepare the dataset for reliable analysis. This stage includes:
* Importing the customer shopping dataset into R.
* Renaming the dataset columns for easier understanding.
* Removing the CustomerCityID column because it provides duplicate city information.
* Checking for missing and blank values.
* Creating a common cleaned dataset for further analysis.

2. Descriptive Statistics – Simrandeep Kaur Grewal

Descriptive statistics are used to summarise and understand the main characteristics of the dataset.The analysis includes:
* Summary statistics for Income, CreditScore and SpendingScore.
* Calculation of standard deviation.
* Distribution of customers across cities by gender.
* Categorisation of customers into age groups.
* Distribution of customers across gender across age groups.
* Categorisation of spending scores into ranges.
* Distribution of customers' spending scores across gender groups.
* Grouping customers into income categories.
* Comparison of income groups across cities and spending score ranges.

3. Cross-Tabulation – Devika

Cross-tabulation is used to examine the relationship between customer cities and spending score ranges. The analysis includes:
* Examining the distribution of customers across cities and spending score categories.
* Calculating row-wise proportions.
* Comparing spending score distributions across different cities.
* Preparing the data for further analysis.
* Creating a histogram to illustrate the distribution of customer spending scores.

Histogram – Distribution of Spending Score: It shows the distribution of customer spending scores across the dataset.

4. Statistical Testing – Harsh

Wilcoxon rank-sum tests are used to compare spending score distributions between different pairs of cities. The analysis includes:
* Preparing the City and SpendingScore variables.
* Performing pairwise Wilcoxon rank-sum tests.
* Applying the Holm adjustment to account for multiple comparisons.
* Using a significance level of 0.05.
* Interpreting the adjusted p-values to determine whether statistically significant differences exist between city pairs.

5.Data Visualisation – Rohan

A boxplot is created to compare the distribution of customer spending scores across different cities.
Boxplot – Spending Score by City: It helps compare the spread, median and distribution of spending scores across cities.

TECHNOLOGIES AND PACKAGES USED
R: Programming language used for data analysis.
RStudio: Development environment for running the R scripts.
readr: Used for importing the CSV dataset.
tibble: Used for displaying and examining dataset structure.
Base R: Used for data manipulation, descriptive statistics, cross-tabulation, statistical testing and visualisation.

HOW TO RUN THE PROJECT 
Follow these steps to run the analysis:
1.Clone or download the Group14 repository from GitHub.
2. Open the Group14.Rproj file in RStudio.
3.Install the required R packages using:
    install.packages("readr")
    install.packages("tibble")
4.Open main.R.
5.Run the script from the project root directory.

The main.R file executes all five R scripts in sequence:

scripts <- c(
  "01_data_loading_Daljit.R",
  "02_descriptive_stats_Simrandeep.R",
  "03_cross_tabulation_compute_Devika.R",
  "04_test_and_analysis_Harsh.R",
  "05_box_plot_Rohan.R"
)

for (s in scripts) {
  source(file.path("R", s), echo = TRUE)
}

The analysis scripts generate the visualisations and save them in the plots/ directory.

OUTPUT
The project produces output in the order of analysis:
1. Data Loading and Cleaning: Imported dataset, renamed columns, missing-values are summarised and cleaned dataset is produced.
2. Descriptive Statistics: Summary statistics, standard deviations, customer proportions are calculated. Income, age and spending scores are grouped into categories.
3. Cross-Tabulation and Histogram: Present customer distribution tables and a histogram of spending scores.
4. Statistical Testing: Pairwise Wilcoxon rank-sum test results with Holm-adjusted p-values and the corresponding statistical conclusion.
5. Data Visualisation: A boxplot compares the distribution of spending scores across cities.

GROUP CONTRIBUTIONS
Group Member     Contribution
Daljit           Data loading and cleaning
Simrandeep       Descriptive statistics
Devika           Cross-tabulation
Harsh            Statistical testing and analysis
Rohan            Data visualisation and boxplot
