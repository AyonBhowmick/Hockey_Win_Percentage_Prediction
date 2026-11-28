install.packages("rvest")
install.packages("dplyr")
install.packages("ggplot2")
install.packages("caret")
install.packages("randomForest")

library(rvest)
library(dplyr)
library(ggplot2)
library(caret)
library(randomForest)

all_hockey_data <- data.frame()

for (i in 1:6) {
  
  url <- paste0(
    "https://scrapethissite.com/pages/forms/?page_num=",
    i,
    "&per_page=100"
  )
  
  page <- read_html(url)
  
  temp_data <- page %>%
    html_node("table") %>%
    html_table()
  
  all_hockey_data <- rbind(all_hockey_data, temp_data)
  
  print(paste("Page", i, "scraped successfully"))
  
  Sys.sleep(1)
}


head(all_hockey_data)
nrow(all_hockey_data)
ncol(all_hockey_data)
str(all_hockey_data)






# Load required libraries
library(rvest)
library(dplyr)

# Create an empty data frame to store all scraped data
all_hockey_data <- data.frame()

# Scrape all pages using pagination
for (i in 1:6) {
  
  # Create URL for each page
  url <- paste0(
    "https://scrapethissite.com/pages/forms/?page_num=",
    i,
    "&per_page=100"
  )
  
  # Read the HTML content of the page
  page <- read_html(url)
  
  # Extract the table from the webpage
  temp_data <- page %>%
    html_node("table") %>%
    html_table()
  
  # Combine current page data with main dataset
  all_hockey_data <- rbind(all_hockey_data, temp_data)
  
  # Print scraping progress
  print(paste("Page", i, "scraped successfully"))
  
  # Add small delay between requests
  Sys.sleep(1)
}

# View first few rows of the scraped dataset
head(all_hockey_data)

# Check dataset size
nrow(all_hockey_data)
ncol(all_hockey_data)

# Save raw scraped dataset as CSV file
write.csv(
  all_hockey_data,
  "hockey_team_performance_data_raw.csv",
  row.names = FALSE
)
getwd()



list.files()

library(dplyr)

hockey_data <- all_hockey_data %>%
  rename(
    team_name = `Team Name`,
    year = Year,
    wins = Wins,
    losses = Losses,
    ot_losses = `OT Losses`,
    win_percentage = `Win %`,
    goals_for = `Goals For (GF)`,
    goals_against = `Goals Against (GA)`,
    goal_difference = `+ / -`
  ) %>%
  mutate(
    year = as.numeric(year),
    wins = as.numeric(wins),
    losses = as.numeric(losses),
    ot_losses = as.numeric(ot_losses),
    win_percentage = as.numeric(win_percentage),
    goals_for = as.numeric(goals_for),
    goals_against = as.numeric(goals_against),
    goal_difference = as.numeric(goal_difference),
    ot_losses = ifelse(is.na(ot_losses), 0, ot_losses)
  ) %>%
  distinct()

colSums(is.na(hockey_data))

write.csv(
  hockey_data,
  "hockey_team_performance_data_final.csv",
  row.names = FALSE
)




nrow(hockey_data)
ncol(hockey_data)
str(hockey_data)
summary(hockey_data)



# Read final cleaned dataset
hockey_data <- read.csv("hockey_team_performance_data_final.csv")

# View dataset
head(hockey_data)

# Check number of records and variables
num_records <- nrow(hockey_data)
num_variables <- ncol(hockey_data)

cat("The final dataset contains", num_records, "records and", num_variables, "variables.\n")

# Show variable names
names(hockey_data)

# Show structure
str(hockey_data)

# Variable description table
variable_description <- data.frame(
  Variable_Name = c(
    "team_name",
    "year",
    "wins",
    "losses",
    "ot_losses",
    "win_percentage",
    "goals_for",
    "goals_against",
    "goal_difference"
  ),
  
  Description = c(
    "Name of the hockey team",
    "Season year",
    "Number of wins in the season",
    "Number of losses in the season",
    "Number of overtime losses",
    "Winning percentage of the team",
    "Total goals scored by the team",
    "Total goals conceded by the team",
    "Difference between goals scored and goals conceded"
  ),
  
  Data_Type = c(
    "Character",
    "Numeric",
    "Numeric",
    "Numeric",
    "Numeric",
    "Numeric",
    "Numeric",
    "Numeric",
    "Numeric"
  )
)

variable_description








# ================================
# Missing Values and Outliers
# ================================

# Read final cleaned dataset
hockey_data <- read.csv("hockey_team_performance_data_final.csv")

# Missing value check
missing_values <- colSums(is.na(hockey_data))
missing_values

# Handle missing values if any remain
hockey_data$ot_losses[is.na(hockey_data$ot_losses)] <- 0

# Check missing values again
colSums(is.na(hockey_data))

# Outlier checking using boxplots
boxplot(
  hockey_data$win_percentage,
  main = "Boxplot of Win Percentage",
  ylab = "Win Percentage"
)

boxplot(
  hockey_data$goals_for,
  main = "Boxplot of Goals For",
  ylab = "Goals For"
)

boxplot(
  hockey_data$goals_against,
  main = "Boxplot of Goals Against",
  ylab = "Goals Against"
)

boxplot(
  hockey_data$goal_difference,
  main = "Boxplot of Goal Difference",
  ylab = "Goal Difference"
)







# ================================
# 4. Data Preprocessing - Final Code
# ================================

library(dplyr)

# Read raw scraped dataset
raw_data <- read.csv("hockey_team_performance_data_raw.csv")

# Check original column names
names(raw_data)

# Rename columns into clean format
hockey_data <- raw_data %>%
  rename(
    team_name = Team.Name,
    year = Year,
    wins = Wins,
    losses = Losses,
    ot_losses = OT.Losses,
    win_percentage = Win..,
    goals_for = Goals.For..GF.,
    goals_against = Goals.Against..GA.,
    goal_difference = X.....
  )

# Convert columns to proper data types
hockey_data <- hockey_data %>%
  mutate(
    year = as.numeric(year),
    wins = as.numeric(wins),
    losses = as.numeric(losses),
    ot_losses = as.numeric(ot_losses),
    win_percentage = as.numeric(win_percentage),
    goals_for = as.numeric(goals_for),
    goals_against = as.numeric(goals_against),
    goal_difference = as.numeric(goal_difference)
  )

# Check missing values before handling
colSums(is.na(hockey_data))

# Replace missing values in ot_losses with 0
hockey_data <- hockey_data %>%
  mutate(
    ot_losses = ifelse(is.na(ot_losses), 0, ot_losses)
  )

# Remove duplicate rows
hockey_data <- hockey_data %>%
  distinct()

# Final dataset check
head(hockey_data)
nrow(hockey_data)
ncol(hockey_data)
str(hockey_data)
summary(hockey_data)
colSums(is.na(hockey_data))

# Save final cleaned dataset
write.csv(
  hockey_data,
  "hockey_team_performance_data_final.csv",
  row.names = FALSE
)

# ================================
# 4. Data Preprocessing
# ================================

library(dplyr)

# Read raw scraped dataset
raw_data <- read.csv("hockey_team_performance_data_raw.csv")

# Check original column names
names(raw_data)

# Rename columns into clean format
hockey_data <- raw_data %>%
  rename(
    team_name = Team.Name,
    year = Year,
    wins = Wins,
    losses = Losses,
    ot_losses = OT.Losses,
    win_percentage = Win..,
    goals_for = Goals.For..GF.,
    goals_against = Goals.Against..GA.,
    goal_difference = X.....
  )

# Check renamed columns
names(hockey_data)
head(hockey_data)




# Convert columns to proper numeric format
hockey_data <- hockey_data %>%
  mutate(
    year = as.numeric(year),
    wins = as.numeric(wins),
    losses = as.numeric(losses),
    ot_losses = as.numeric(ot_losses),
    win_percentage = as.numeric(win_percentage),
    goals_for = as.numeric(goals_for),
    goals_against = as.numeric(goals_against),
    goal_difference = as.numeric(goal_difference)
  )

# Check missing values before handling
colSums(is.na(hockey_data))

# Replace missing values in ot_losses with 0
hockey_data <- hockey_data %>%
  mutate(
    ot_losses = ifelse(is.na(ot_losses), 0, ot_losses)
  )

# Check missing values after handling
colSums(is.na(hockey_data))



# Create new features
hockey_data <- hockey_data %>%
  mutate(
    total_games = wins + losses + ot_losses,
    performance_category = case_when(
      win_percentage >= 0.55 ~ "High",
      win_percentage >= 0.45 & win_percentage < 0.55 ~ "Average",
      win_percentage < 0.45 ~ "Low"
    )
  )

# View new features
head(hockey_data)









# Select variables for modeling
model_data <- hockey_data %>%
  select(
    year,
    wins,
    losses,
    ot_losses,
    goals_for,
    goals_against,
    goal_difference,
    total_games,
    win_percentage
  )

# Check selected model dataset
head(model_data)
str(model_data)





# Check data types
str(model_data)

# Check missing values in model dataset
colSums(is.na(model_data))

# Remove duplicates
hockey_data <- hockey_data %>%
  distinct()

# Save preprocessed dataset
write.csv(
  hockey_data,
  "hockey_team_performance_preprocessed.csv",
  row.names = FALSE
)

# Save modeling dataset
write.csv(
  model_data,
  "hockey_model_data.csv",
  row.names = FALSE
)



# ================================
# Clear Output After Preprocessing
# ================================

cat("Preprocessing completed successfully.\n\n")

cat("Preprocessed Dataset Information:\n")
cat("Number of records:", nrow(hockey_data), "\n")
cat("Number of variables:", ncol(hockey_data), "\n\n")

cat("Modeling Dataset Information:\n")
cat("Number of records:", nrow(model_data), "\n")
cat("Number of variables:", ncol(model_data), "\n\n")

cat("Missing Values in Modeling Dataset:\n")
print(colSums(is.na(model_data)))

cat("\nVariable Names in Preprocessed Dataset:\n")
print(names(hockey_data))

cat("\nVariable Names in Modeling Dataset:\n")
print(names(model_data))

cat("\nFirst 6 Rows of Preprocessed Dataset:\n")
print(head(hockey_data))

cat("\nFirst 6 Rows of Modeling Dataset:\n")
print(head(model_data))

cat("\nFiles saved successfully:\n")
cat("1. hockey_team_performance_preprocessed.csv\n")
cat("2. hockey_model_data.csv\n")


# ================================
# 5. Modeling and Analysis
# ================================

# Read modeling dataset
model_data <- read.csv("hockey_model_data.csv")

# Check model dataset
head(model_data)
str(model_data)
summary(model_data)

# Define target variable
target_variable <- "win_percentage"

# Check number of rows and columns
cat("Modeling dataset contains", nrow(model_data), "records and", ncol(model_data), "variables.\n")




# Load required library
library(caret)

# Set seed for reproducibility
set.seed(123)

# Create 80:20 train-test split
train_index <- createDataPartition(
  model_data$win_percentage,
  p = 0.8,
  list = FALSE
)

train_data <- model_data[train_index, ]
test_data <- model_data[-train_index, ]

# Show training and testing dataset size
cat("Training records:", nrow(train_data), "\n")
cat("Testing records:", nrow(test_data), "\n")




# ================================
# Linear Regression Model
# ================================

# Train Linear Regression model
lm_model <- lm(
  win_percentage ~ year + wins + losses + ot_losses +
    goals_for + goals_against + goal_difference + total_games,
  data = train_data
)

# Show model summary
summary(lm_model)

# Predict on test data
lm_predictions <- predict(lm_model, test_data)

# Calculate evaluation metrics
lm_rmse <- sqrt(mean((test_data$win_percentage - lm_predictions)^2))
lm_mae <- mean(abs(test_data$win_percentage - lm_predictions))
lm_r2 <- cor(test_data$win_percentage, lm_predictions)^2

# Show Linear Regression results clearly
cat("Linear Regression Results:\n")
cat("RMSE:", lm_rmse, "\n")
cat("MAE:", lm_mae, "\n")
cat("R-squared:", lm_r2, "\n")

# ================================
# Random Forest Regression Model
# ================================

# Load required library
library(randomForest)

# Train Random Forest model
rf_model <- randomForest(
  win_percentage ~ year + wins + losses + ot_losses +
    goals_for + goals_against + goal_difference + total_games,
  data = train_data,
  ntree = 500,
  importance = TRUE
)

# Predict on test data
rf_predictions <- predict(rf_model, test_data)

# Calculate evaluation metrics
rf_rmse <- sqrt(mean((test_data$win_percentage - rf_predictions)^2))
rf_mae <- mean(abs(test_data$win_percentage - rf_predictions))
rf_r2 <- cor(test_data$win_percentage, rf_predictions)^2

# Show Random Forest results clearly
cat("Random Forest Regression Results:\n")
cat("RMSE:", rf_rmse, "\n")
cat("MAE:", rf_mae, "\n")
cat("R-squared:", rf_r2, "\n")




# ================================
# Model Comparison Table
# ================================

model_comparison <- data.frame(
  Model = c("Linear Regression", "Random Forest Regression"),
  RMSE = c(lm_rmse, rf_rmse),
  MAE = c(lm_mae, rf_mae),
  R_squared = c(lm_r2, rf_r2)
)

print(model_comparison)

# Save model comparison table
write.csv(
  model_comparison,
  "model_comparison_results.csv",
  row.names = FALSE
)



# Feature importance from Random Forest
importance(rf_model)

# Plot feature importance
varImpPlot(rf_model)












# Create folder to save all figures
dir.create("project_figures", showWarnings = FALSE)










library(dplyr)
library(ggplot2)

# Read final dataset
hockey_data <- read.csv("hockey_team_performance_data_final.csv")

# Check dataset
head(hockey_data)
str(hockey_data)





head(hockey_data)

cat("Number of records:", nrow(hockey_data), "\n")
cat("Number of variables:", ncol(hockey_data), "\n")




p1 <- ggplot(hockey_data, aes(x = win_percentage)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Win Percentage",
    x = "Win Percentage",
    y = "Frequency"
  )

p1

ggsave(
  "project_figures/figure_win_percentage_distribution.png",
  plot = p1,
  width = 8,
  height = 5
)





p1 <- ggplot(hockey_data, aes(x = win_percentage)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Win Percentage",
    x = "Win Percentage",
    y = "Frequency"
  )

p1

ggsave(
  "project_figures/figure_win_percentage_distribution.png",
  plot = p1,
  width = 8,
  height = 5
)





p2 <- ggplot(hockey_data, aes(x = goals_for)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Goals Scored",
    x = "Goals For",
    y = "Frequency"
  )

p2

ggsave(
  "project_figures/figure_goals_for_distribution.png",
  plot = p2,
  width = 8,
  height = 5
)






p3 <- ggplot(hockey_data, aes(x = goals_against)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Goals Against",
    x = "Goals Against",
    y = "Frequency"
  )

p3

ggsave(
  "project_figures/figure_goals_against_distribution.png",
  plot = p3,
  width = 8,
  height = 5
)


p4 <- ggplot(hockey_data, aes(x = goals_for, y = win_percentage)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Goals Scored vs Win Percentage",
    x = "Goals For",
    y = "Win Percentage"
  )

p4

ggsave(
  "project_figures/figure_goals_for_vs_win_percentage.png",
  plot = p4,
  width = 8,
  height = 5
)





p4 <- ggplot(hockey_data, aes(x = goals_for, y = win_percentage)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Goals Scored vs Win Percentage",
    x = "Goals For",
    y = "Win Percentage"
  )

p4

ggsave(
  "project_figures/figure_goals_for_vs_win_percentage.png",
  plot = p4,
  width = 8,
  height = 5
)




p4 <- ggplot(hockey_data, aes(x = goals_for, y = win_percentage)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Goals Scored vs Win Percentage",
    x = "Goals For",
    y = "Win Percentage"
  )

p4

ggsave(
  "project_figures/figure_goals_for_vs_win_percentage.png",
  plot = p4,
  width = 8,
  height = 5
)

p5 <- ggplot(hockey_data, aes(x = goals_against, y = win_percentage)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Goals Against vs Win Percentage",
    x = "Goals Against",
    y = "Win Percentage"
  )

p5

ggsave(
  "project_figures/figure_goals_against_vs_win_percentage.png",
  plot = p5,
  width = 8,
  height = 5
)








p6 <- ggplot(hockey_data, aes(x = goal_difference, y = win_percentage)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Goal Difference vs Win Percentage",
    x = "Goal Difference",
    y = "Win Percentage"
  )

p6

ggsave(
  "project_figures/figure_goal_difference_vs_win_percentage.png",
  plot = p6,
  width = 8,
  height = 5
)






install.packages("corrplot")





library(corrplot)

numeric_data <- hockey_data %>%
  select(
    wins,
    losses,
    ot_losses,
    win_percentage,
    goals_for,
    goals_against,
    goal_difference
  )

cor_matrix <- cor(numeric_data)

png(
  "project_figures/figure_correlation_heatmap.png",
  width = 900,
  height = 700
)

corrplot(
  cor_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "red",
  tl.srt = 45,
  number.cex = 0.7
)

dev.off()




missing_data <- data.frame(
  Variable = names(hockey_data),
  Missing_Count = colSums(is.na(hockey_data))
)

p7 <- ggplot(missing_data, aes(x = reorder(Variable, Missing_Count), y = Missing_Count)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Missing Values in Final Dataset",
    x = "Variable",
    y = "Missing Count"
  )

p7

ggsave(
  "project_figures/figure_missing_values.png",
  plot = p7,
  width = 8,
  height = 5
)







p8 <- ggplot(hockey_data, aes(y = win_percentage)) +
  geom_boxplot(fill = "steelblue") +
  labs(
    title = "Boxplot of Win Percentage",
    y = "Win Percentage"
  )

p8

ggsave(
  "project_figures/figure_boxplot_win_percentage.png",
  plot = p8,
  width = 6,
  height = 5
)


p9 <- ggplot(hockey_data, aes(y = goals_for)) +
  geom_boxplot(fill = "steelblue") +
  labs(
    title = "Boxplot of Goals For",
    y = "Goals For"
  )

p9

ggsave(
  "project_figures/figure_boxplot_goals_for.png",
  plot = p9,
  width = 6,
  height = 5
)



p10 <- ggplot(hockey_data, aes(y = goals_against)) +
  geom_boxplot(fill = "steelblue") +
  labs(
    title = "Boxplot of Goals Against",
    y = "Goals Against"
  )

p10

ggsave(
  "project_figures/figure_boxplot_goals_against.png",
  plot = p10,
  width = 6,
  height = 5
)




p11 <- ggplot(hockey_data, aes(y = goal_difference)) +
  geom_boxplot(fill = "steelblue") +
  labs(
    title = "Boxplot of Goal Difference",
    y = "Goal Difference"
  )

p11

ggsave(
  "project_figures/figure_boxplot_goal_difference.png",
  plot = p11,
  width = 6,
  height = 5
)



hockey_data <- hockey_data %>%
  mutate(
    total_games = wins + losses + ot_losses,
    performance_category = case_when(
      win_percentage >= 0.55 ~ "High",
      win_percentage >= 0.45 & win_percentage < 0.55 ~ "Average",
      win_percentage < 0.45 ~ "Low"
    )
  )

p12 <- ggplot(hockey_data, aes(x = performance_category)) +
  geom_bar(fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Performance Categories",
    x = "Performance Category",
    y = "Number of Teams"
  )

p12

ggsave(
  "project_figures/figure_performance_category_distribution.png",
  plot = p12,
  width = 8,
  height = 5
)




split_data <- data.frame(
  Dataset = c("Training Data", "Testing Data"),
  Records = c(nrow(train_data), nrow(test_data))
)

p13 <- ggplot(split_data, aes(x = Dataset, y = Records, fill = Dataset)) +
  geom_col(color = "black") +
  labs(
    title = "Training and Testing Data Split",
    x = "Dataset",
    y = "Number of Records"
  ) +
  theme(legend.position = "none")

p13

ggsave(
  "project_figures/figure_train_test_split.png",
  plot = p13,
  width = 7,
  height = 5
)


split_data <- data.frame(
  Dataset = c("Training Data", "Testing Data"),
  Records = c(nrow(train_data), nrow(test_data))
)

p13 <- ggplot(split_data, aes(x = Dataset, y = Records, fill = Dataset)) +
  geom_col(color = "black") +
  labs(
    title = "Training and Testing Data Split",
    x = "Dataset",
    y = "Number of Records"
  ) +
  theme(legend.position = "none")

p13

ggsave(
  "project_figures/figure_train_test_split.png",
  plot = p13,
  width = 7,
  height = 5
)






lm_result <- data.frame(
  actual = test_data$win_percentage,
  predicted = lm_predictions
)

p14 <- ggplot(lm_result, aes(x = actual, y = predicted)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Actual vs Predicted Win Percentage - Linear Regression",
    x = "Actual Win Percentage",
    y = "Predicted Win Percentage"
  )

p14

ggsave(
  "project_figures/figure_actual_vs_predicted_linear_regression.png",
  plot = p14,
  width = 8,
  height = 5
)




rf_result <- data.frame(
  actual = test_data$win_percentage,
  predicted = rf_predictions
)

p15 <- ggplot(rf_result, aes(x = actual, y = predicted)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Actual vs Predicted Win Percentage - Random Forest",
    x = "Actual Win Percentage",
    y = "Predicted Win Percentage"
  )

p15

ggsave(
  "project_figures/figure_actual_vs_predicted_random_forest.png",
  plot = p15,
  width = 8,
  height = 5
)



rf_result <- data.frame(
  actual = test_data$win_percentage,
  predicted = rf_predictions
)

p15 <- ggplot(rf_result, aes(x = actual, y = predicted)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Actual vs Predicted Win Percentage - Random Forest",
    x = "Actual Win Percentage",
    y = "Predicted Win Percentage"
  )

p15

ggsave(
  "project_figures/figure_actual_vs_predicted_random_forest.png",
  plot = p15,
  width = 8,
  height = 5
)





                             
 

rf_result <- data.frame(
  actual = test_data$win_percentage,
  predicted = rf_predictions
)

p15 <- ggplot(rf_result, aes(x = actual, y = predicted)) +
  geom_point(color = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Actual vs Predicted Win Percentage - Random Forest",
    x = "Actual Win Percentage",
    y = "Predicted Win Percentage"
  )

p15

ggsave(
  "project_figures/figure_actual_vs_predicted_random_forest.png",
  plot = p15,
  width = 8,
  height = 5
)



model_comparison <- data.frame(
  Model = c("Linear Regression", "Random Forest Regression"),
  RMSE = c(lm_rmse, rf_rmse),
  MAE = c(lm_mae, rf_mae),
  R_squared = c(lm_r2, rf_r2)
)

p16 <- ggplot(model_comparison, aes(x = Model, y = RMSE, fill = Model)) +
  geom_col(color = "black") +
  labs(
    title = "RMSE Comparison of Models",
    x = "Model",
    y = "RMSE"
  ) +
  theme(legend.position = "none")

p16

ggsave(
  "project_figures/figure_rmse_comparison.png",
  plot = p16,
  width = 8,
  height = 5
)

p17 <- ggplot(model_comparison, aes(x = Model, y = MAE, fill = Model)) +
  geom_col(color = "black") +
  labs(
    title = "MAE Comparison of Models",
    x = "Model",
    y = "MAE"
  ) +
  theme(legend.position = "none")

p17

ggsave(
  "project_figures/figure_mae_comparison.png",
  plot = p17,
  width = 8,
  height = 5
)

p17 <- ggplot(model_comparison, aes(x = Model, y = MAE, fill = Model)) +
  geom_col(color = "black") +
  labs(
    title = "MAE Comparison of Models",
    x = "Model",
    y = "MAE"
  ) +
  theme(legend.position = "none")

p17

ggsave(
  "project_figures/figure_mae_comparison.png",
  plot = p17,
  width = 8,
  height = 5
)


p18 <- ggplot(model_comparison, aes(x = Model, y = R_squared, fill = Model)) +
  geom_col(color = "black") +
  labs(
    title = "R-squared Comparison of Models",
    x = "Model",
    y = "R-squared"
  ) +
  theme(legend.position = "none")

p18

ggsave(
  "project_figures/figure_r_squared_comparison.png",
  plot = p18,
  width = 8,
  height = 5
)





png(
  "project_figures/figure_feature_importance_random_forest.png",
  width = 900,
  height = 700
)

varImpPlot(
  rf_model,
  main = "Feature Importance - Random Forest Regression"
)

dev.off()



list.files("project_figures")



