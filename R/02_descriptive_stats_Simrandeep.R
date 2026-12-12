#Descriptive Statistics by Simrandeep Kaur Grewal

#Descriptive statistics are used to summarise and understand the main characteristics of a dataset.
#They help to identify the central tendency, spread and distribution of numerical variables.
#In this analysis, we will examine Income, CreditScore and SpendingScore.
#We will also analyse the distribution of individuals based on Gender, City, Age and Income.

#Loading tibble package
#The tibble package is used to provide a more readable and convenient way to display datasets.
#The glimpse() function is used to view the structure of the dataset.
library(tibble)      
print(glimpse(df)) #to display concise display of the dataset, including the column names, data types and sample data


#Income analysis will help to understand the financial characteristics and earning patterns of individuals.

#To display summary of Income, including mean, median, minimum, maximum, first quadrant and third quadrant
#Mean represents the average value, while the median represents the middle value of the observations.
#The minimum and maximum values help to identify the range of the data.
#The first and third quartiles show the distribution of observations and help to understand the spread of the data.
summary(df$Income) 

#To calculate standard deviatioin of Income variable
#Standard deviation measures how much individual observations differ from the mean.
#Higher standard deviation indicates greater variability while lower standard deviation indicates that values are closer to the mean.
sd(df$Income) 

#CreditScore analysis will provide an overview of the creditworthiness of individuals.

#To display summary of CreditScore, including mean, median, minimum, maximum, first quadrant, third quadrant
summary(df$CreditScore) 

#To calculate standard deviation of CreditScore variable
sd(df$CreditScore)  

#SpendingScore analysis helps to understand differences in individuals' spending behaviour.

#To display summary of SpendingScore, including mean, median, minimum, maximum, first quadrant, third quadrant
summary(df$SpendingScore) 

#To calculate standard deviation of SpendingScore
sd(df$SpendingScore) 

#A contingency table is created to examine the relationship between Gender and City.
#Row-wise proportions are calculated to compare the distribution of individuals across different cities within each gender group.
#This analysis helps to identify whether the geographical distribution of individuals differs between genders.
#The proportions in each group add up to 1 (or 100%), making comparisons easier.

#To calculate and display the proportion of individuals in each city within each gender group
print(prop.table(table(df$Gender, df$City),margin=1))  

#Age is converted from a numerical variable into a categorical variable to simplify demographic analysis.
#Individuals are divided into three age groups to identify differences in age distribution.
#Categorisation makes it easier to compare the age composition of different gender groups.

#To create age groups: 1 = 30 or below, 2 = 31–60, 3 = above 60
df$AgeRange <- ifelse(df$Age <= 30, "1",
                      ifelse(df$Age <= 60, "2", "3")) 

#The resulting age categories are used to examine the proportion of individuals belonging to each age group within each gender.

#To calculate the row-wise proportions of age groups within each gender
prop.table(table(df$Gender, df$AgeRange), margin = 1) 

#SpendingScore is converted into three categories to simplify the analysis of spending behaviour.
#Categorising the spending scores helps to distinguish between individuals with low, medium and high spending scores.
#The analysis allows us to compare spending patterns between different gender groups.

#To categorise SpendingScore into three ranges: 1-30, 31-60 and 61-100
df$SpendingScoreRange <-ifelse(df$SpendingScore <=33,"1-33",
                               ifelse(df$SpendingScore <=66,"34-66", "67-100"))
#Row-wise proportions are used to examine how spending behaviour is distributed within each gender group.
#This helps to identify which spending category is more common among each gender.

#To calculate the row-wise proportions of spending score ranges within each gender
prop.table(table(df$Gender, df$SpendingScoreRange),margin=1) 

#To remove decimal points and keeps only the integer part of each value without rounding
#The trunc() function removes decimal places from Income without rounding the values.
df$Income_<- trunc(df$Income) 

#Income is categorised into five groups to make comparisons between different income levels easier.
#Grouping income values helps to identify the distribution of individuals across different income brackets.
#These categories can be used to investigate potential relationships between income, geographical location and spending behaviour.
#To group income into five categories based on income ranges
df$IncomeRange <-ifelse(df$Income_<= 200000, '1',
                        ifelse(df$Income_<= 400000, "2",
                               ifelse(df$Income_<= 600000, "3", 
                                      ifelse(df$Income_<= 800000, "4", "5") ))) 

# A contingency table is created to examine the distribution of income categories across different cities.

#To calculate the proportion of each income group across different cities
#Results can provide insight into geographical differences in the income distribution of individuals.
prop.table(table(df$IncomeRange, df$City),margin = 1)
#Row-wise proportions show how individuals within each income category are distributed across cities.
#Analysis helps to identify the cities in which individuals from different income groups are more commonly represented.

#To calculate the proportion of each income group across different spendingscore range
prop.table(table(df$IncomeRange, df$SpendingScoreRange), margin = 1) 
#Row-wise proportions show the distribution of spending behaviour within each income group.
#Analysis examines the relationship between income categories and spending score categories and helps identify whether higher-income individuals are more commonly represented in particular spending categories.
#This helps to investigate whether individuals with different income levels demonstrate different spending patterns.
#Results provide an overview of the relationship between income and spending behaviour.

#Overall, this descriptive findings can be used as a foundation for further statistical analysis and data visualisation.