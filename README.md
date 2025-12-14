# 📊 BI Project – Customer Subscription Prediction

## 1. Introduction
Analyzing customer behavior has become one of the most important fields in data science, as companies rely on predictive models to understand how customers interact with different products, offers, and services. These models help predict which customers are most likely to subscribe to a particular service, thus supporting decision-making and improving the efficiency of marketing campaigns.

In this project, we use the **R programming language** to analyze and implement two fundamental classification algorithms:

- **Logistic Regression**
- **Decision Tree**

The primary objective is to predict **customer subscription status (Yes / No)** based on purchasing characteristics and behaviors.

We then compare the performance of the two models using the following metrics:
- Accuracy  
- Precision  
- Recall  
- Sensitivity  
- Specificity  

Finally, we select the best-performing model based on the obtained results.

---

## 2. Algorithms

### 2.1 Logistic Regression
Logistic Regression is one of the most popular binary classification algorithms. It calculates the probability that a sample belongs to a specific class (here: **Yes**).

The algorithm uses a logistic function to convert outputs into probability values between **0 and 1**.

**Characteristics:**
- Simple and fast
- Suitable for linear data
- Easy to interpret
- Provides clear probability estimates

---

### 2.2 Decision Tree
A Decision Tree divides data into nodes based on the most influential variable at each stage, forming a decision path that leads to a final classification.

**Characteristics:**
- Handles nonlinear relationships
- Easy to read and interpret
- Suitable for mixed data (numerical and categorical)
- Effective at capturing variable interactions

In this project, the Decision Tree demonstrated very strong performance, as shown in the results section.

---

## 3. Dataset Description

### 3.1 Data Description
The dataset contains various features describing customer demographics and purchasing behavior. Key attributes include:

- **Gender**: Male / Female  
- **Age**: Customer age  
- **Item Purchased**: Product type  
- **Category**: Product category (e.g., clothing, electronics)  
- **Purchase Amount (USD)**: Transaction value  
- **Location**: City or region  
- **Size**: Product size (if applicable)  
- **Color**: Selected color  
- **Season**: Season of purchase  
- **Review Rating**: Rating scale (1–5)  
- **Shipping Type**: Express / Standard  
- **Discount Applied**: Yes / No  
- **Promo Code Used**: Yes / No  
- **Preferred Payment Method**: Credit Card, PayPal, Cash  
- **Previous Purchases**: Purchase history count  
- **Frequency of Purchases**: Daily / Weekly / Monthly  

**Target Variable:**
- **Subscription Status**
  - Yes = Subscribed
  - No = Not Subscribed

---

### 3.2 Data Processing
Before building the models, the following preprocessing steps were applied:

- Removed missing values  
- Removed Customer ID (irrelevant for prediction)  
- Converted text fields to factors  
- Balanced the dataset using **ROSE** due to class imbalance  

**Original Distribution:**
- No: 2847  
- Yes: 1053  

**Balanced Distribution (ROSE):**
- No: 1963  
- Yes: 1937  

This significantly improved model accuracy and reduced classification bias.

---

## 4. Results and Analysis

### 4.1 Logistic Regression Results

| Metric        | Value |
|--------------|-------|
| Accuracy     | 0.881 |
| Precision    | 0.827 |
| Recall       | 0.962 |
| Sensitivity  | 0.962 |
| Specificity  | 0.801 |

**Observations:**
- Strong ability to predict subscribed customers (high recall)
- Balanced overall classification performance

---

### 4.2 Decision Tree Results

| Metric        | Value |
|--------------|-------|
| Accuracy     | 0.895 |
| Precision    | 0.825 |
| Recall       | 1.000 |
| Sensitivity  | 1.000 |
| Specificity  | 0.790 |

**Observations:**
- Perfect detection of all subscribed customers
- Slightly higher accuracy than Logistic Regression
- Minor trade-off in specificity

---

### 4.3 Model Comparison

| Metric / Model | Decision Tree | Logistic Regression |
|---------------|--------------|---------------------|
| Accuracy      | 0.895        | 0.881               |
| Precision     | 0.825        | 0.827               |
| Recall        | 1.000        | 0.962               |
| Sensitivity   | 1.000        | 0.962               |
| Specificity   | 0.790        | 0.801               |

**Final Verdict:**  
The **Decision Tree** model was selected as the best-performing model because it:
- Achieved the highest accuracy
- Delivered perfect recall (no missed subscriptions)

---

## 5. Conclusion
This project demonstrates a practical application of classification algorithms in customer behavior analysis.

Using a real-world business dataset, two models were developed:
- Logistic Regression
- Decision Tree

After evaluation, the Decision Tree model showed superior performance, making it highly suitable for marketing and decision-support systems.

The project also highlights the effectiveness of **R** in data preprocessing, handling imbalance, and building accurate predictive models.

---

## 6. References
1. Hosmer, D. W., Lemeshow, S., & Sturdivant, R. X. (2013). *Applied Logistic Regression* (3rd ed.). Wiley.  
2. Breiman, L., Friedman, J. H., Olshen, C. J., & Stone, C. J. (1984). *Classification and Regression Trees*. Wadsworth.  
3. Cantarella, M., & Lunardon, N. (2022). **ROSE: Random Over-Sampling Examples**.  
   https://cran.r-project.org/package=ROSE  
4. Kaggle (2023). *Customer Shopping Trends Dataset*.

---

## 7. Appendix

### 7.1 Data Balancing Experiments

#### 7.1.1 Original Imbalanced Dataset
- No: 2847  
- Yes: 1053  

Issues observed:
- Bias toward the "No" class
- Lower performance on subscribed customers
- Reduced accuracy

These results were excluded from final evaluation.

---

#### 7.1.2 Oversampling
- Improved recall
- Introduced redundancy and noise
- Less stable than ROSE

Not adopted in final results.

---

#### 7.1.3 ROSE Technique
- Generated synthetic balanced samples
- Provided best stability and performance

Final balance:
- Yes ≈ 1937  
- No ≈ 1963  

---

### 7.2 Overfitting Check

**Logistic Regression:**
- Train Accuracy ≈ 90.3%
- Test Accuracy ≈ 88.1%

**Decision Tree:**
- Train Accuracy ≈ 89.6%
- Test Accuracy ≈ 89.4%

The small gap indicates **no overfitting**.

---

### 7.3 Decision Tree Pruning
- Optimal CP value: **0.01**
- Pruned and original trees showed nearly identical performance

**Conclusion:**
- No significant gain from pruning
- Original tree retained for final results
