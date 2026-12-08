df <- read.csv("NSDUH_2024_full.csv")
head(df)
#dimension of df
dim(df)
data <- subset(df, select = c(IRAMDEYR, IRWRKSTAT18, AGE3, IRSEX, EDUHIGHCAT, IRMARIT))  # dataframe that keep only the six study variables
dim(data)   # should now be 58633 rows and 6 columns
head(data)  # look at the first 6 rows of the new data set

#comparing codes
table(data$IRAMDEYR, useNA = "ifany")     # past-year MDE: 0 = No, 1 = Yes, NA = ages 12-17
table(data$IRWRKSTAT18, useNA = "ifany")  # employment: 1 = full time, 2 = part time, 3 = unemployed, 4 = other, 99 = ages 12-17
table(data$AGE3, useNA = "ifany")         # age: codes 1-3 = ages 12-17, codes 4-11 = adults 18 and older
table(data$IRSEX, useNA = "ifany")        # sex: 1 = male, 2 = female
table(data$EDUHIGHCAT, useNA = "ifany")   # education: 1 = less than high school, 2 = high school, 3 = some college, 4 = college graduate, 5 = ages 12-17
table(data$IRMARIT, useNA = "ifany")      # marital status: 1 = married, 2 = widowed, 3 = divorced/separated, 4 = never married, 99 = skip (age 14 or younger)

#keeping adult who are 18 years and older
mydf <- subset(data, AGE3 >= 4)  # keep respondents with AGE3 codes 4-11 (ages 18 and older)
table(mydf$AGE3)           # check that only codes 4 to 11 are left

#Set codes with no meaning to missing (NA)
mydf$IRWRKSTAT18[mydf$IRWRKSTAT18 == 99] <- NA  # 99 = 12-17 year olds, not a real employment status
mydf$EDUHIGHCAT[mydf$EDUHIGHCAT == 5] <- NA     # 5 = 12-17 year olds, not a real education level
mydf$IRMARIT[mydf$IRMARIT == 99] <- NA          # 99 = legitimate skip (age 14 or younger)
mydf$IRAMDEYR[!(mydf$IRAMDEYR %in% c(0, 1))] <- NA  # anything other than 0 (No) or 1 (Yes) is missing
colSums(is.na(mydf))  # count the missing values in each variable

#NOW THERE IS NO NULL VALUES SO WE CAN GO ON WITH ANALYSIS

#Recode the variables into labelled categories
# Response variable: past-year MDE (1 = Yes, 0 = No), already binary
mydf$MDE <- factor(mydf$IRAMDEYR, levels = c(1, 0), labels = c("Yes", "No"))

# Main risk factor: employment status, keeps its 4 categories (full time = reference)
mydf$EMPLOY <- factor(mydf$IRWRKSTAT18, levels = 1:4,
                      labels = c("Full time", "Part time", "Unemployed", "Other"))

# Age: 8 adult codes  (18-20 = reference)
mydf$AGE3 <- factor(mydf$AGE3, levels = 4:11,
                      labels = c("18-20", "21-23", "24-25", "26-29",
                                 "30-34", "35-49", "50-64", "65+"))  # all 8 AGE3 categories, 18-20 = reference
# Sex (male = reference)
mydf$SEX <- factor(mydf$IRSEX, levels = 1:2, labels = c("Male", "Female"))

# Education: same 4 categories, order reversed so college graduate = reference
mydf$EDUC <- factor(mydf$EDUHIGHCAT, levels = 4:1,
                    labels = c("College graduate", "Some college/associate",
                               "High school graduate", "Less than high school"))

# Marital status (married = reference)
mydf$MARITAL <- factor(mydf$IRMARIT, levels = 1:4,
                       labels = c("Married", "Widowed", "Divorced/separated", "Never married"))

#Table 1, the distribution of each variable
nrow(mydf)  # total sample size; should be 47299

# Count (n) and percentage (%) for each variable
table(mydf$MDE)                                # number with and without past-year MDE
round(100 * prop.table(table(mydf$MDE)), 1)    # percentage with and without MDE

table(mydf$EMPLOY)                             # number in each employment group
round(100 * prop.table(table(mydf$EMPLOY)), 1) # percentage in each employment group

table(mydf$AGE3)                             # number in each age group
round(100 * prop.table(table(mydf$AGE3)), 1) # percentage in each age group

table(mydf$SEX)                                # number of males and females
round(100 * prop.table(table(mydf$SEX)), 1)    # percentage of males and females

table(mydf$EDUC)                               # number in each education level
round(100 * prop.table(table(mydf$EDUC)), 1)   # percentage in each education level

table(mydf$MARITAL)                             # number in each marital status
round(100 * prop.table(table(mydf$MARITAL)), 1) # percentage in each marital status

#Table 2, each variable crossed with MDE (row percentages)
# Employment status by MDE
table(mydf$EMPLOY, mydf$MDE)                                # counts: rows = employment groups, columns = MDE Yes/No
round(100 * prop.table(table(mydf$EMPLOY, mydf$MDE), 1), 1) # row %: share of each employment group with/without MDE

# Age group by MDE
table(mydf$AGE3, mydf$MDE)                                # counts for each age group
round(100 * prop.table(table(mydf$AGE3, mydf$MDE), 1), 1) # row % for each age group

# Sex by MDE
table(mydf$SEX, mydf$MDE)                                   # counts for males and females
round(100 * prop.table(table(mydf$SEX, mydf$MDE), 1), 1)    # row % for males and females

# Education by MDE
table(mydf$EDUC, mydf$MDE)                                  # counts for each education level
round(100 * prop.table(table(mydf$EDUC, mydf$MDE), 1), 1)   # row % for each education level

# Marital status by MDE
table(mydf$MARITAL, mydf$MDE)                                 # counts for each marital status
round(100 * prop.table(table(mydf$MARITAL, mydf$MDE), 1), 1)  # row % for each marital status
#check the expected counts yourself:
expected_check <- function(x) {
  e <- chisq.test(table(x, mydf$MDE), correct = FALSE)$expected  # expected count in each cell if MDE and x were independent
  c(smallest = round(min(e), 1),                                 # smallest expected count in the table
    pct_below_5 = round(100 * mean(e < 5), 1))                    # % of cells with expected count below 5
}

expected_check(mydf$EMPLOY)   # smallest expected count and % of cells below 5
expected_check(mydf$AGE3)
expected_check(mydf$SEX)
expected_check(mydf$EDUC)
expected_check(mydf$MARITAL)  # smallest should be about 158.9 (widowed, MDE = Yes)

#Chi-square test of independence for each variable
chisq.test(table(mydf$EMPLOY, mydf$MDE), correct = FALSE)   # employment vs MDE; expect X-squared = 166.2, df = 3
chisq.test(table(mydf$AGE3, mydf$MDE), correct = FALSE)   # age vs MDE; expect 928.6, df = 4
chisq.test(table(mydf$SEX, mydf$MDE), correct = FALSE)      # sex vs MDE; expect 261.1, df = 1
chisq.test(table(mydf$EDUC, mydf$MDE), correct = FALSE)     # education vs MDE; expect 146.0, df = 3
chisq.test(table(mydf$MARITAL, mydf$MDE), correct = FALSE)  # marital status vs MDE; expect 807.3, df = 3


#Raw odds ratios with 95% confidence intervals
# Function that calculates the odds ratio of MDE for each category compared with the first (reference) category
odds_ratio <- function(x) {
  tab <- table(x, mydf$MDE)                          # joint table: categories by MDE Yes/No
  odds <- tab[, "Yes"] / tab[, "No"]                 # odds of MDE in each category
  or <- odds / odds[1]                               # divide by the odds in the reference category
  se <- sqrt(1/tab[, "Yes"] + 1/tab[, "No"] +        # standard error of log(OR)
               1/tab[1, "Yes"] + 1/tab[1, "No"])
  lower <- exp(log(or) - 1.96 * se)                  # lower limit of the 95% CI
  upper <- exp(log(or) + 1.96 * se)                  # upper limit of the 95% CI
  round(cbind(OR = or, Lower = lower, Upper = upper), 2)  # put the results side by side, 2 decimals
}

odds_ratio(mydf$EMPLOY)   # odds ratios vs. full time
odds_ratio(mydf$AGE3)   # odds ratios vs. ages 18-25
odds_ratio(mydf$SEX)      # odds ratio for female vs. male
odds_ratio(mydf$EDUC)     # odds ratios vs. college graduate
odds_ratio(mydf$MARITAL)  # odds ratios vs. married

#The 2×2 comparison of unemployed vs. full time
two <- subset(mydf, EMPLOY %in% c("Full time", "Unemployed"))  # keep only full-time and unemployed adults
two$EMPLOY <- droplevels(two$EMPLOY)                            # remove the empty Part time and Other categories
table(two$EMPLOY, two$MDE)                                      # the 2x2 table
chisq.test(table(two$EMPLOY, two$MDE), correct = FALSE)         # expect X-squared = 69.3, df = 1

#Clustered bar chart of MDE by employment status
rp <- round(100 * prop.table(table(mydf$EMPLOY, mydf$MDE), 1), 1)  # row % of MDE Yes/No in each employment group

bp <- barplot(t(rp), beside = TRUE,                # t() flips the table so Yes/No bars sit side by side in each group
              ylim = c(0, 100),                    # y-axis from 0 to 100 percent
              col = c("blue", "red"),         # dark bars = MDE Yes, light bars = MDE No
              xlab = "Employment status",          # x-axis label
              ylab = "Percent of employment group",# y-axis label
              legend.text = c("MDE: Yes", "MDE: No"),            # legend labels
              args.legend = list(x = "top", horiz = TRUE, bty = "n",
                                 inset = c(0, -0.12), xpd = TRUE))  # legend above the plot, so it doesn't cover the bars
text(bp, t(rp) + 3, paste0(t(rp), "%"), cex = 0.8)  # write each percentage just above its bar

#Figure 2: Percentage with MDE in every category
vars <- c("EMPLOY", "AGE3", "SEX", "EDUC", "MARITAL")  # the five explanatory variables

pct_yes <- unlist(lapply(vars, function(v)               # for each variable, take the row % with MDE = Yes
  round(100 * prop.table(table(mydf[[v]], mydf$MDE), 1)[, "Yes"], 1)))

group <- rep(1:5, times = sapply(vars, function(v) nlevels(mydf[[v]])))  # which variable each category belongs to

red  <- "firebrick3"  # red used in Figure 1
blue <- "steelblue3"  # blue used in Figure 1
pal  <- colorRampPalette(c(red, blue))(5)  # 5 shades blending from red to blue

par(mar = c(4.5, 11, 1, 1))  # widen the left margin so category names fit

barplot(rev(pct_yes), horiz = TRUE, las = 1,
        xlim = c(0, 20),
        col = rev(pal[group]),        # each variable gets its own shade
        border = NA,                  # no black outlines
        xlab = "Percent with past-year MDE", cex.names = 0.8)

abline(v = 100 * mean(mydf$MDE == "Yes"), lty = 2, lwd = 2, col = "black")  # dashed line at the overall rate (11.0%)

par(mar = c(5, 4, 4, 2) + 0.1)  # reset margins

############################################
###DATA PREPARATION FOR PREDICTIVE MODELLING
############################################

# Keep only the variables needed for analysis
mydf_final <- mydf[, c("MDE","EMPLOY","AGE3","SEX","EDUC","MARITAL")]

# Convert variables to factors
mydf_final$MDE <- factor(mydf_final$MDE,levels = c("No", "Yes"))
mydf_final$EMPLOY <- factor(mydf_final$EMPLOY)
mydf_final$AGE3 <- factor(mydf_final$AGE3)
mydf_final$SEX <- factor(mydf_final$SEX)
mydf_final$EDUC <- factor(mydf_final$EDUC)
mydf_final$MARITAL <- factor(mydf_final$MARITAL)
head(mydf_final)

#####################################
# DATA SPLITTING
#####################################
set.seed(123)
n <- nrow(mydf_final)
train_index <- sample(
  1:n,
  size = floor(0.7 * n)
)
train_df <- mydf_final[train_index, ]
test_df <- mydf_final[-train_index, ]
# Check sample sizes
nrow(train_df)
nrow(test_df)

#####################################
# LOGISTIC REGRESSION
#####################################
logit_model_train <- glm(MDE ~ EMPLOY + AGE3 + SEX + EDUC + MARITAL, data = train_df, family = binomial)
summary(logit_model_train)

# Adjusted odds ratios
exp(coef(logit_model_train))
# 95% confidence intervals using Wald method
exp(confint.default(logit_model_train))
# Combine into one table
OR_table <- cbind(
  Adjusted_OR = exp(coef(logit_model_train)),
  Lower_95CI = exp(confint.default(logit_model_train))[, 1],
  Upper_95CI = exp(confint.default(logit_model_train))[, 2]
)
round(OR_table, 3)

test_prob <- predict(logit_model_train, newdata = test_df, type = "response")  # predicted probability of MDE for each test adult
#Calculating MSE OF LOGISTIC
actual <- as.numeric(test_df$MDE == "Yes")
mse <- mean((actual - test_prob)^2)
mse

library(pROC)

roc_obj <- roc(
  response = test_df$MDE,
  predictor = test_prob,
  levels = c("No", "Yes"),
  direction = "<"
)
plot(roc_obj)
auc(roc_obj)

#####################################
# CONFUSION MATRIX
#####################################

predicted_class <- factor(
  ifelse(test_prob > 0.5, "Yes", "No"),
  levels = c("No", "Yes")
)
table(
  Actual = test_df$MDE,
  Predicted = predicted_class
)

#####################################
# ACCURACY
#####################################

mean(predicted_class == test_df$MDE)


############################################
###DATA PREPARATION FOR PREDICTIVE MODELLING
############################################

# Keep only the variables needed for analysis
mydf_final <- mydf[, c("MDE", "EMPLOY", "AGE3", "SEX", "EDUC", "MARITAL")]

# Convert variables to factors
mydf_final$MDE <- factor(mydf_final$MDE, levels = c("No", "Yes"))   # "No" first, so "Yes" is the event modelled
mydf_final$EMPLOY <- factor(mydf_final$EMPLOY)
mydf_final$AGE3 <- factor(mydf_final$AGE3)
mydf_final$SEX <- factor(mydf_final$SEX)
mydf_final$EDUC <- factor(mydf_final$EDUC)
mydf_final$MARITAL <- factor(mydf_final$MARITAL)
head(mydf_final)

#####################################
# DATA SPLITTING (70% training, 30% testing)
#####################################
set.seed(123)
n <- nrow(mydf_final)
train_index <- sample(1:n, size = floor(0.7 * n))
train_df <- mydf_final[train_index, ]
test_df <- mydf_final[-train_index, ]

# Check sample sizes and that MDE is similar in both parts
nrow(train_df)
nrow(test_df)
round(100 * prop.table(table(train_df$MDE)), 2)
round(100 * prop.table(table(test_df$MDE)), 2)

#####################################
# LOGISTIC REGRESSION (fitted on training data)
#####################################
logit_model_train <- glm(MDE ~ EMPLOY + AGE3 + SEX + EDUC + MARITAL,
                         data = train_df, family = binomial)
summary(logit_model_train)

# Adjusted odds ratios with Wald 95% confidence intervals
OR_table <- cbind(
  Adjusted_OR = exp(coef(logit_model_train)),
  Lower_95CI  = exp(confint.default(logit_model_train))[, 1],
  Upper_95CI  = exp(confint.default(logit_model_train))[, 2]
)
round(OR_table, 3)

#####################################
# PREDICTED PROBABILITIES
#####################################
train_prob <- predict(logit_model_train, newdata = train_df, type = "response")  # used ONLY to choose the cut-off
test_prob  <- predict(logit_model_train, newdata = test_df,  type = "response")  # used ONLY to evaluate

summary(test_prob)   # the highest predicted probability is well below 0.5

#####################################
# MSE (BRIER SCORE) ON TEST DATA
#####################################
actual <- as.numeric(test_df$MDE == "Yes")
mse <- mean((actual - test_prob)^2)
mse
mse_null <- mean((actual - mean(train_df$MDE == "Yes"))^2)   # MSE if everyone gets the average risk
mse_null
1 - mse / mse_null                                            # Efron R-squared (share of MSE explained)

#####################################
# ROC CURVE AND AUC (DISCRIMINATION - does not depend on the cut-off)
#####################################
library(pROC)

roc_obj <- roc(response = test_df$MDE, predictor = test_prob,
               levels = c("No", "Yes"), direction = "<")
auc(roc_obj)
ci.auc(roc_obj)   # 95% CI for the AUC (DeLong method)

#####################################
# CHOOSING THE CUT-OFF: YOUDEN INDEX (on TRAINING data only)
#####################################
# ROC curve on the training data
roc_train <- roc(response = train_df$MDE, predictor = train_prob,
                 levels = c("No", "Yes"), direction = "<")

# Youden cut-off: the probability that maximises sensitivity + specificity - 1
cut_off <- coords(roc_train, x = "best", best.method = "youden", ret = "threshold")$threshold
cut_off   # about 0.10

#####################################
# CONFUSION MATRIX ON TEST DATA
#####################################
predicted_class <- factor(ifelse(test_prob >= cut_off, "Yes", "No"), levels = c("No", "Yes"))
cm <- table(Actual = test_df$MDE, Predicted = predicted_class)
cm

#####################################
# EVALUATION METRICS ON TEST DATA
#####################################
TP <- cm["Yes", "Yes"]; FN <- cm["Yes", "No"]
FP <- cm["No", "Yes"];  TN <- cm["No", "No"]

accuracy    <- (TP + TN) / sum(cm)
sensitivity <- TP / (TP + FN)          # share of MDE cases correctly identified (recall)
specificity <- TN / (TN + FP)          # share of non-cases correctly identified
precision   <- TP / (TP + FP)          # share of predicted "Yes" that truly have MDE
npv         <- TN / (TN + FN)          # share of predicted "No" that truly do not have MDE
f1          <- 2 * precision * sensitivity / (precision + sensitivity)
bal_acc     <- (sensitivity + specificity) / 2

round(c(Cutoff = cut_off, Accuracy = accuracy, Sensitivity = sensitivity,
        Specificity = specificity, Precision = precision, NPV = npv,
        F1 = f1, Balanced_Accuracy = bal_acc, AUC = as.numeric(auc(roc_obj))), 4)

# Accuracy of a "model" that always predicts No (for comparison)
mean(test_df$MDE == "No")

#####################################
# ROC CURVE WITH THE CUT-OFF MARKED
#####################################
plot(roc_obj, legacy.axes = TRUE, col = "steelblue3", lwd = 2,
     main = paste0("ROC curve, test data (AUC = ", round(auc(roc_obj), 3), ")"))
points(specificity, sensitivity, pch = 19, col = "firebrick3", cex = 1.4)
legend("bottomright", bty = "n", pch = 19, col = "firebrick3",
       legend = paste("Youden cut-off =", round(cut_off, 3)))


####CLEAN DATA SET FOR LOGISTIC AND MACHINE LEARNING IN PYTHON
write.csv(mydf, "mydf.csv", row.names = FALSE)  # saves mydf as a CSV file, without an extra column of row numbers
getwd()                                         # shows the folder where mydf.csv was saved
