library(caret)
library(rpart)
library(dplyr)
library(ROSE)

set.seed(123)

data <- read.csv("shopping_trends.csv", stringsAsFactors = FALSE)
cat("Rows:", nrow(data), "- Columns:", ncol(data), "\n")

if ("Customer.ID" %in% names(data)) {
  data <- data %>% select(-Customer.ID)
}

names(data) <- make.names(names(data))

data$Subscription.Status <- as.factor(data$Subscription.Status)

if (all(c("No", "Yes") %in% levels(data$Subscription.Status))) {
  data$Subscription.Status <- factor(data$Subscription.Status,
                                     levels = c("No", "Yes"))
}

factor_cols <- c(
  "Gender", "Item.Purchased", "Category", "Location",
  "Size", "Color", "Season", "Payment.Method",
  "Shipping.Type", "Discount.Applied", "Promo.Code.Used",
  "Preferred.Payment.Method", "Frequency.of.Purchases"
)

for (col in factor_cols) {
  if (col %in% names(data)) {
    data[[col]] <- as.factor(data[[col]])
  }
}

data <- data[complete.cases(data), ]

rose_out <- ROSE(Subscription.Status ~ ., data = data, seed = 123)
data_balanced <- rose_out$data

data_balanced$Subscription.Status <- factor(data_balanced$Subscription.Status,
                                            levels = c("No", "Yes"))

set.seed(123)
target_col <- "Subscription.Status"
positive_class <- "Yes"

train_index <- createDataPartition(data_balanced[[target_col]], p = 0.7, list = FALSE)
train_data  <- data_balanced[train_index, ]
test_data   <- data_balanced[-train_index, ]

cat("Train size:", nrow(train_data), "\n")
cat("Test size:", nrow(test_data), "\n\n")

log_formula <- as.formula(paste(target_col, "~ ."))

log_model <- glm(log_formula, data = train_data, family = binomial)
log_prob  <- predict(log_model, newdata = test_data, type = "response")

log_pred  <- ifelse(log_prob > 0.5, "Yes", "No")
log_pred  <- factor(log_pred, levels = levels(test_data[[target_col]]))

log_cm <- confusionMatrix(log_pred,
                          test_data[[target_col]],
                          positive = positive_class)

cat("Logistic Regression\n")
print(log_cm$table)
cat("\n")
cat("Accuracy   :", log_cm$overall["Accuracy"], "\n")
cat("Precision  :", log_cm$byClass["Precision"], "\n")
cat("Recall     :", log_cm$byClass["Recall"], "\n")
cat("Sensitivity:", log_cm$byClass["Sensitivity"], "\n")
cat("Specificity:", log_cm$byClass["Specificity"], "\n\n")

tree_model <- rpart(log_formula, data = train_data, method = "class")
tree_pred  <- predict(tree_model, newdata = test_data, type = "class")

tree_cm <- confusionMatrix(tree_pred,
                           test_data[[target_col]],
                           positive = positive_class)

cat("Decision Tree\n")
print(tree_cm$table)
cat("\n")
cat("Accuracy   :", tree_cm$overall["Accuracy"], "\n")
cat("Precision  :", tree_cm$byClass["Precision"], "\n")
cat("Recall     :", tree_cm$byClass["Recall"], "\n")
cat("Sensitivity:", tree_cm$byClass["Sensitivity"], "\n")
cat("Specificity:", tree_cm$byClass["Specificity"], "\n\n")

comparison_df <- data.frame(
  Model       = c("Logistic Regression", "Decision Tree"),
  Accuracy    = c(log_cm$overall["Accuracy"],    tree_cm$overall["Accuracy"]),
  Precision   = c(log_cm$byClass["Precision"],   tree_cm$byClass["Precision"]),
  Recall      = c(log_cm$byClass["Recall"],      tree_cm$byClass["Recall"]),
  Sensitivity = c(log_cm$byClass["Sensitivity"], tree_cm$byClass["Sensitivity"]),
  Specificity = c(log_cm$byClass["Specificity"], tree_cm$byClass["Specificity"])
)

print(comparison_df)
write.csv(comparison_df, "model_comparison_results.csv", row.names = FALSE)

best_model <- comparison_df$Model[which.max(comparison_df$Accuracy)]
cat("\nBest model:", best_model, "\n")
