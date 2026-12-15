#Cross tabulation - Devika

# Open the dataset for inspection and list its column names.
View(df) #reviewing dataset
print("The columns of this dataset:")
colnames(df)

#After assessing the column names we have decided to do further analysis on
#spending score and city 

#Create a new table 

# Cross-tabulate city and spending-score range, then divide each count by
# its city total. Each city row with observations sums to 1.
prop.table(table(df$City, df$SpendingScoreRange), margin = 1) 

#After assessing the proportion, we have decided to do a comparison of mean
# across cities over spending score

# Keep the columns relevant to the analysis in a separate data frame.
df_mean <- df[,c("Gender","City","Income_","SpendingScore","SpendingScoreRange")]

# Inspect the selected columns before cleaning their values.
View(df_mean)

# Trim whitespace from column names and convert the grouping variables to
# character so their labels can be cleaned before tabulation.
names(df_mean) <- trimws(names(df_mean))
df_mean$City <- trimws(as.character(df_mean$City))
df_mean$SpendingScoreRange <- trimws(as.character(df_mean$SpendingScoreRange))

# Standardise range labels so equivalent labels are grouped together.
df_mean$SpendingScoreRange <- gsub(" ", "", df_mean$SpendingScoreRange)   # remove spaces
df_mean$SpendingScoreRange <- gsub("–", "-", df_mean$SpendingScoreRange)  # en dash -> hyphen

# Fix the column order
# Set the factor levels from lowest to highest spending range.
# Any label that does not match these levels is converted to NA.
df_mean$SpendingScoreRange <- factor(df_mean$SpendingScoreRange,
                                     levels = c("1-33", "34-66", "67-100"))

# Rows = cities, columns = spending-score ranges, values = counts
# Unlike the earlier proportion table, this table shows raw customer counts.
# By default, table() excludes observations missing either grouping value.
count_table <- table(CustomerCity = df_mean$City,
                     SpendingScoreRange = df_mean$SpendingScoreRange)

print(count_table)  #cross tabulation on identifying the Customer distribution across cities


#Spending score is the dependent variable here
#Plotting a histogram

names(df_mean) <- trimws(names(df_mean))

# Create the folder if it doesn't already exist
output_dir <- "plots"
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

# Open the PNG device inside that folder
# Send the histogram and any overlays to histogram.png instead of the screen.
png(file.path(output_dir, "histogram.png"),  width = 1200,
    height = 800,
    res = 120)

# Plot histogram
# Group scores into 10-point bins from 0 to 100 and show customer counts.
# include.lowest = TRUE makes sure a score of 0 is included in the first bin.
hist(
  df_mean$SpendingScore,
  breaks = seq(0, 100, by = 10),
  include.lowest = TRUE,
  main = "Distribution of Spending Score",
  xlab = "Spending Score",
  ylab = "Number of Customers",
  col = "skyblue",
  border = "white",
  xlim = c(0, 100)
)

# Add a legend to the plot
# The blue swatch matches the histogram bars. Despite the legend label,
# this code does not calculate or plot a mean spending score.
legend(
  "topright",
  legend = "Mean Spending Score",
  fill = "skyblue",
  border = "white",
  bty = "n"
)

# Remove missing or non-finite scores
# Keep only finite values for the density estimate.
scores <- df_mean$SpendingScore[is.finite(df_mean$SpendingScore)]

# Estimate the distribution curve
# Evaluate a smoothed estimate of the score distribution from 0 to 100.
spending_density <- density(scores, from = 0, to = 100)

# Scale density to customer counts (histogram bin width = 10)
# Multiply by the number of finite scores and the bin width so the curve
# can be compared with the histogram on the same count axis.
lines(
  spending_density$x,
  spending_density$y * length(scores) * 10,
  col = "gray",
  lwd = 2
)

# Close the graphics device to finish writing the PNG file.
dev.off()