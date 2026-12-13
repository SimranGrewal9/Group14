# Clean city labels (removes stray spaces that can affect labels)
# Clean city labels
# Remove extra spaces from city names to keep labels consistent
df$City <- factor(trimws(as.character(df$City)))

# Define colours for the cities
# Define five different shades of green for the cities
city_colors <- c(
  "#D9F0D3",
  "#A6DBA0",
  "#5AAE61",
  "#1B7837",
  "#00441B"
)

# Create plots folder if it doesn't exist
# Create a plots folder if it does not already exist
if (!dir.exists("plots")) {
  dir.create("plots")
}

# Save boxplot as PNG
# Set up a PNG file to save the boxplot
# Specify the image width, height and resolution
png(
  filename = file.path("plots", "boxplot.png"),
  width = 1200,
  height = 800,
  res = 120
)

# Create a boxplot to compare spending scores across different cities
boxplot(
  SpendingScore ~ City,
  data = df,
  main = "Customer Spending Score by City",
  xlab = "City",
  ylab = "Spending Score",
  col = city_colors,
  border = "darkgreen",
  las = 1,
  cex.axis = 0.8,
  cex.lab = 1.1,
  outline = TRUE
)

# Add a legend to identify the cities and their colours
legend(
  "topright",
  legend = levels(as.factor(df$City)),
  fill = city_colors,
  title = "City",
  bty = "n",
  cex = 0.8
)

# Close the PNG graphics device after saving the plot
dev.off() 
