# Import data from an online CSV file
data <- read.csv("https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv")

# View first few rows
print(head(data))

# Chart 1: Scatter plot
png("chart1_scatter.png")
plot(
  data$sepal_length,
  data$petal_length,
  main = "Sepal Length vs Petal Length",
  xlab = "Sepal Length",
  ylab = "Petal Length",
  pch = 19
)
dev.off()

# Chart 2: Boxplot
png("chart2_boxplot.png")
boxplot(
  sepal_length ~ species,
  data = data,
  main = "Sepal Length by Species",
  xlab = "Species",
  ylab = "Sepal Length"
)
dev.off()

# Chart 3: Histogram
png("chart3_histogram.png")
hist(
  data$petal_length,
  main = "Distribution of Petal Length",
  xlab = "Petal Length"
)
dev.off()
