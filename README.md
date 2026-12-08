# Employment and Major Depressive Episodes Among U.S. Adults

### Statistical Analysis and Predictive Modeling Using the 2024 NSDUH

This project examines the association between employment status and past-year major depressive episodes (MDE) among **47,299 U.S. adults** using the 2024 National Survey on Drug Use and Health (NSDUH).

It combines statistical analysis in **R** with logistic regression and machine learning in **Python** to investigate employment-related differences in MDE and evaluate how well demographic characteristics predict MDE.

## Research Questions

1. Is employment status associated with past-year MDE after accounting for age, sex, educational attainment, and marital status?
2. How well do these five variables predict past-year MDE, and do machine learning classifiers outperform logistic regression?

## Project Overview

The project includes:

- Data cleaning and categorical variable recoding.
- Exploratory analysis and visualization.
- Pearson chi-square tests of independence.
- Crude and adjusted odds ratios with 95% confidence intervals.
- Logistic regression and confounding assessment.
- Class imbalance handling using SMOTE-N.
- Comparison of four classification models.
- Model evaluation using confusion matrices, precision, recall, F1 score, balanced accuracy, and ROC-AUC.

Logistic regression achieved the highest ROC-AUC (**0.671**) and identified approximately **66% of MDE cases** in the test set. Its low precision highlights the limits of predicting MDE using demographic variables alone.

## Data Source

The study uses the **2024 National Survey on Drug Use and Health public-use file**, released by the **Substance Abuse and Mental Health Services Administration (SAMHSA)**.

| Sample characteristic | Count |
| --- | ---: |
| Respondents in the original dataset | 58,633 |
| Adolescents excluded | 11,334 |
| Adults in the analytic sample | 47,299 |
| Adults reporting past-year MDE | 5,205 |
| Adults without past-year MDE | 42,094 |

Approximately **11.0%** of the analytic sample reported a past-year MDE.

All analyses are **unweighted**. Counts and percentages describe the analytic sample rather than nationally weighted population estimates.

## Study Variables

| Source variable | Analysis variable | Description | Categories |
| --- | --- | --- | --- |
| `IRAMDEYR` | `MDE` | Past-year major depressive episode | Yes, No |
| `IRWRKSTAT18` | `EMPLOY` | Employment status | Full time, Part time, Unemployed, Other |
| `AGE3` | `AGE3` | Age group | 18–20, 21–23, 24–25, 26–29, 30–34, 35–49, 50–64, 65+ |
| `IRSEX` | `SEX` | Sex | Male, Female |
| `EDUHIGHCAT` | `EDUC` | Educational attainment | College graduate, Some college/associate, High school graduate, Less than high school |
| `IRMARIT` | `MARITAL` | Marital status | Married, Widowed, Divorced/separated, Never married |

Reference categories for the adjusted statistical model are:

- Full-time employment.
- Ages 18–20.
- Male.
- College graduate.
- Married.

The “Other” employment category includes several groups, such as students, retirees, homemakers, and people unable to work.

## Project Files

| File | Description |
| --- | --- |
| `Statistical Analysis Codes.R` | Data preparation, descriptive analysis, chi-square tests, crude odds ratios, visualizations, and additional logistic regression evaluation. |
| `Predictive Modelling Codes.ipynb` | SMOTE-N oversampling, classifier comparison, adjusted logistic regression, confounding assessment, and model diagnostics. |
| `Employment and MDE Final Term Paper - Group 3.docx` | Complete research paper containing the background, methods, results, interpretation, and references. |
| `NSDUH_2024_full.csv` | Required source dataset; obtain separately. |
| `mydf.csv` | Prepared six-column dataset used by the Python notebook; generate using the R export command below. |

## Methodology

### 1. Data Preparation

- Selected the outcome and five explanatory variables.
- Restricted the sample to adults aged 18 or older.
- Recoded non-substantive response codes as missing.
- Converted variables into labeled categorical values.
- Examined missingness across the study variables.
- Prepared the analytic dataset for statistical analysis and predictive modeling.

The final analytic sample contained **47,299 adults**.

### 2. Descriptive and Bivariate Analysis

The R analysis summarizes:

- Frequency and percentage distributions.
- MDE prevalence within each explanatory-variable category.
- Cross-tabulations with row percentages.
- Pearson chi-square tests of independence.
- Expected cell counts.
- Crude odds ratios and 95% confidence intervals.
- Visual comparisons of MDE across employment and demographic groups.

### 3. Adjusted Logistic Regression

A binary logistic regression model was fitted to the original adult sample in Python using `statsmodels`.

The model estimates the association between employment status and MDE while adjusting for:

- Age group.
- Sex.
- Educational attainment.
- Marital status.

Additional analyses include:

- Comparisons of crude and adjusted employment odds ratios.
- Likelihood-ratio tests.
- McFadden and Nagelkerke pseudo-R².
- Hosmer–Lemeshow goodness-of-fit testing.
- Generalized variance inflation factors.
- Cook’s distance.

This full-sample statistical model uses the original data without SMOTE-N oversampling.

### 4. Predictive Modeling

The Python notebook uses a random **70/30 train/test split** with `random_state=42`.

| Dataset | Observations |
| --- | ---: |
| Training set before oversampling | 33,109 |
| Test set | 14,190 |
| Training set after SMOTE-N | 58,928 |

The split is not explicitly stratified.

Because all five predictors are categorical, the training data are balanced using **SMOTE-N**, implemented as `SMOTEN` in `imbalanced-learn`.

Oversampling produces **29,464 observations per class**. Only the training set is oversampled; the test set retains its original class distribution.

The following classifiers are compared:

| Model | Configuration |
| --- | --- |
| Logistic regression | `max_iter=10000` |
| K-nearest neighbors | `n_neighbors=3` |
| Decision tree | `random_state=42` |
| Random forest | `random_state=42`, otherwise default settings |

The R script also contains a separate logistic regression workflow using seed `123`, a Brier score, ROC-AUC, and a Youden threshold selected from training data. That workflow is separate from the Python classifier comparison below.

## Key Findings

### Employment Status and MDE

| Employment status | Observed MDE prevalence | Adjusted odds ratio | 95% confidence interval |
| --- | ---: | ---: | ---: |
| Full time | 9.9% | 1.000 | Reference |
| Part time | 14.4% | 1.350 | 1.242–1.468 |
| Unemployed | 14.8% | 1.385 | 1.238–1.550 |
| Other | 10.3% | 1.321 | 1.224–1.425 |

After adjustment for age, sex, education, and marital status:

- Unemployed adults had approximately **39% higher odds** of MDE than full-time workers.
- Part-time workers had approximately **35% higher odds**.
- Adults in the “Other” employment category had approximately **32% higher odds**.

These estimates describe associations and relative odds. They do not establish causal effects.

### Predictive Model Performance

Results are reported from the final paper for the test set of **14,190 adults**. Precision, recall, and F1 refer to the MDE “Yes” class.

| Model | Accuracy | Precision | Recall | F1 score | Balanced accuracy | ROC-AUC |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **Logistic regression** | 0.600 | **0.167** | **0.660** | **0.266** | **0.626** | **0.671** |
| K-nearest neighbors | **0.859** | 0.141 | 0.055 | 0.079 | 0.507 | 0.542 |
| Decision tree | 0.573 | 0.154 | 0.641 | 0.248 | 0.603 | 0.634 |
| Random forest | 0.574 | 0.154 | 0.640 | 0.248 | 0.603 | 0.634 |

Logistic regression achieved the highest ROC-AUC, precision, recall, F1 score, and balanced accuracy among the four models.

It correctly identified **1,030 of 1,560 MDE cases**, but also produced **5,145 false positives**. Approximately one in six adults flagged by the model actually reported an MDE.

KNN achieved the highest accuracy among the four models but detected only **5.5% of MDE cases**. A classifier that always predicted “No” would achieve approximately **89% accuracy** on this test set, demonstrating why accuracy alone is insufficient for evaluating an imbalanced outcome.

## Technologies Used

| Area | Tools |
| --- | --- |
| Statistical analysis | R, pROC |
| Data preparation | pandas, NumPy |
| Statistical modeling | statsmodels, SciPy |
| Machine learning | scikit-learn |
| Class imbalance handling | imbalanced-learn, SMOTEN |
| Visualization | Matplotlib, seaborn, base R graphics |
| Development environment | Jupyter Notebook |

## Running the Project

### 1. Obtain the Data

Obtain the 2024 NSDUH public-use dataset and codebook from SAMHSA.

Make the source data available as:

```text
NSDUH_2024_full.csv
```

Place the file in the repository root and preserve the original source variable names. The scripts do not automatically download or convert the source data.

### 2. Run the R Analysis

The paper reports using **R 4.3.3**.

Install the required external R package:

```r
install.packages("pROC")
```

Set the working directory to the repository root and run:

```r
source("Statistical Analysis Codes.R")
```

After running the script, export the six analysis columns required by the Python notebook:

```r
write.csv(
  mydf_final[, c("MDE", "AGE3", "EDUC", "EMPLOY", "SEX", "MARITAL")],
  "mydf.csv",
  row.names = FALSE
)
```

**Export note:** The script’s existing final export writes `mydf`, which retains original source columns alongside the labeled variables. Run the command above to replace that output with the six-column dataset expected by the notebook. Including the additional source columns would change the notebook’s predictors.

### 3. Set Up Python

The notebook metadata records **Python 3.13.1**.

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on macOS or Linux:

```bash
source .venv/bin/activate
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install the required packages:

```bash
python -m pip install jupyterlab ipykernel pandas numpy scipy matplotlib seaborn scikit-learn statsmodels imbalanced-learn
```

Register the environment as a Jupyter kernel:

```bash
python -m ipykernel install --user --name nsduh-mde --display-name "Python (NSDUH MDE)"
```

Launch Jupyter:

```bash
python -m jupyter lab
```

### 4. Run the Notebook

1. Open `Predictive Modelling Codes.ipynb`.
2. Select the **Python (NSDUH MDE)** kernel.
3. Ensure `mydf.csv` is available in the notebook’s working directory.
4. Skip the initial five package-installation cells, which include environment-specific `mamba` commands.
5. Run the notebook from the imports cell onward in order.

## Outputs

The analysis produces:

- Descriptive frequency tables.
- MDE cross-tabulations.
- Chi-square test results.
- Crude and adjusted odds-ratio tables.
- Employment and demographic comparison charts.
- Classification reports.
- Confusion matrices.
- ROC curves.
- Confounding comparisons.
- Model fit and diagnostic results.

Most outputs display in the R session or notebook rather than being saved as separate files.

## Reproducibility Notes

- Reported results come from the final paper and saved notebook outputs; they have not been independently recomputed for this README.
- Dependency versions are not pinned.
- Exact predictions may vary across software versions, particularly for KNN because many adults share identical categorical profiles.
- The R script contains some older expected-value comments. Check actual output against the final paper; the implemented age variable contains eight adult categories.

## Limitations

- The cross-sectional design cannot establish whether employment status preceded an MDE.
- The analysis does not apply survey weights or account for NSDUH’s complex sampling design.
- Sample percentages should not be interpreted as nationally weighted prevalence estimates.
- Only five demographic predictors are included.
- The “Other” employment category combines heterogeneous groups.
- Predictive models are evaluated using a single train/test split.
- Low precision and modest discrimination limit individual-level prediction.

The models are exploratory research outputs and have not been validated for clinical use.

## Future Work

Potential extensions include:

- Incorporating survey weights and design variables.
- Adding income, physical health, disability, substance use, and other relevant predictors.
- Examining interactions between employment status, age, and sex.
- Using cross-validation and hyperparameter tuning.
- Comparing alternative approaches to class imbalance.
- Evaluating precision–recall curves and probability calibration after oversampling.

## Acknowledgments

This project uses the 2024 NSDUH public-use data released by SAMHSA. The accompanying term paper provides the full research references and methodological discussion.Prediction

# Employment Status and Major Depressive Episodes Among U.S. Adults

### Statistical Analysis and Predictive Modeling Using the 2024 NSDUH

This project examines the association between employment status and past-year major depressive episodes (MDE) among **47,299 U.S. adults** using the 2024 National Survey on Drug Use and Health (NSDUH).

It combines statistical analysis in **R** with logistic regression and machine learning in **Python** to investigate employment-related differences in MDE and evaluate how well demographic characteristics predict MDE.

**Authors:** Christian Takyi Mensah and Genevieve Armah Donkor  
**Course:** STAT 6940 — Final Term Paper

## Research Questions

1. Is employment status associated with past-year MDE after accounting for age, sex, educational attainment, and marital status?
2. How well do these five variables predict past-year MDE, and do machine learning classifiers outperform logistic regression?

## Project Overview

The project includes:

- Data cleaning and categorical variable recoding.
- Exploratory analysis and visualization.
- Pearson chi-square tests of independence.
- Crude and adjusted odds ratios with 95% confidence intervals.
- Logistic regression and confounding assessment.
- Class imbalance handling using SMOTE-N.
- Comparison of four classification models.
- Model evaluation using confusion matrices, precision, recall, F1 score, balanced accuracy, and ROC-AUC.

Logistic regression achieved the highest ROC-AUC (**0.671**) and identified approximately **66% of MDE cases** in the test set. Its low precision highlights the limits of predicting MDE using demographic variables alone.

## Data Source

The study uses the **2024 National Survey on Drug Use and Health public-use file**, released by the **Substance Abuse and Mental Health Services Administration (SAMHSA)**.

| Sample characteristic | Count |
| --- | ---: |
| Respondents in the original dataset | 58,633 |
| Adolescents excluded | 11,334 |
| Adults in the analytic sample | 47,299 |
| Adults reporting past-year MDE | 5,205 |
| Adults without past-year MDE | 42,094 |

Approximately **11.0%** of the analytic sample reported a past-year MDE.

All analyses are **unweighted**. Counts and percentages describe the analytic sample rather than nationally weighted population estimates.

## Study Variables

| Source variable | Analysis variable | Description | Categories |
| --- | --- | --- | --- |
| `IRAMDEYR` | `MDE` | Past-year major depressive episode | Yes, No |
| `IRWRKSTAT18` | `EMPLOY` | Employment status | Full time, Part time, Unemployed, Other |
| `AGE3` | `AGE3` | Age group | 18–20, 21–23, 24–25, 26–29, 30–34, 35–49, 50–64, 65+ |
| `IRSEX` | `SEX` | Sex | Male, Female |
| `EDUHIGHCAT` | `EDUC` | Educational attainment | College graduate, Some college/associate, High school graduate, Less than high school |
| `IRMARIT` | `MARITAL` | Marital status | Married, Widowed, Divorced/separated, Never married |

Reference categories for the adjusted statistical model are:

- Full-time employment.
- Ages 18–20.
- Male.
- College graduate.
- Married.

The “Other” employment category includes several groups, such as students, retirees, homemakers, and people unable to work.

## Project Files

| File | Description |
| --- | --- |
| `Statistical Analysis Codes.R` | Data preparation, descriptive analysis, chi-square tests, crude odds ratios, visualizations, and additional logistic regression evaluation. |
| `Predictive Modelling Codes.ipynb` | SMOTE-N oversampling, classifier comparison, adjusted logistic regression, confounding assessment, and model diagnostics. |
| `Employment and MDE Final Term Paper - Group 3.docx` | Complete research paper containing the background, methods, results, interpretation, and references. |
| `NSDUH_2024_full.csv` | Required source dataset; obtain separately. |
| `mydf.csv` | Prepared six-column dataset used by the Python notebook; generate using the R export command below. |

## Methodology

### 1. Data Preparation

- Selected the outcome and five explanatory variables.
- Restricted the sample to adults aged 18 or older.
- Recoded non-substantive response codes as missing.
- Converted variables into labeled categorical values.
- Examined missingness across the study variables.
- Prepared the analytic dataset for statistical analysis and predictive modeling.

The final analytic sample contained **47,299 adults**.

### 2. Descriptive and Bivariate Analysis

The R analysis summarizes:

- Frequency and percentage distributions.
- MDE prevalence within each explanatory-variable category.
- Cross-tabulations with row percentages.
- Pearson chi-square tests of independence.
- Expected cell counts.
- Crude odds ratios and 95% confidence intervals.
- Visual comparisons of MDE across employment and demographic groups.

### 3. Adjusted Logistic Regression

A binary logistic regression model was fitted to the original adult sample in Python using `statsmodels`.

The model estimates the association between employment status and MDE while adjusting for:

- Age group.
- Sex.
- Educational attainment.
- Marital status.

Additional analyses include:

- Comparisons of crude and adjusted employment odds ratios.
- Likelihood-ratio tests.
- McFadden and Nagelkerke pseudo-R².
- Hosmer–Lemeshow goodness-of-fit testing.
- Generalized variance inflation factors.
- Cook’s distance.

This full-sample statistical model uses the original data without SMOTE-N oversampling.

### 4. Predictive Modeling

The Python notebook uses a random **70/30 train/test split** with `random_state=42`.

| Dataset | Observations |
| --- | ---: |
| Training set before oversampling | 33,109 |
| Test set | 14,190 |
| Training set after SMOTE-N | 58,928 |

The split is not explicitly stratified.

Because all five predictors are categorical, the training data are balanced using **SMOTE-N**, implemented as `SMOTEN` in `imbalanced-learn`.

Oversampling produces **29,464 observations per class**. Only the training set is oversampled; the test set retains its original class distribution.

The following classifiers are compared:

| Model | Configuration |
| --- | --- |
| Logistic regression | `max_iter=10000` |
| K-nearest neighbors | `n_neighbors=3` |
| Decision tree | `random_state=42` |
| Random forest | `random_state=42`, otherwise default settings |

The R script also contains a separate logistic regression workflow using seed `123`, a Brier score, ROC-AUC, and a Youden threshold selected from training data. That workflow is separate from the Python classifier comparison below.

## Key Findings

### Employment Status and MDE

| Employment status | Observed MDE prevalence | Adjusted odds ratio | 95% confidence interval |
| --- | ---: | ---: | ---: |
| Full time | 9.9% | 1.000 | Reference |
| Part time | 14.4% | 1.350 | 1.242–1.468 |
| Unemployed | 14.8% | 1.385 | 1.238–1.550 |
| Other | 10.3% | 1.321 | 1.224–1.425 |

After adjustment for age, sex, education, and marital status:

- Unemployed adults had approximately **39% higher odds** of MDE than full-time workers.
- Part-time workers had approximately **35% higher odds**.
- Adults in the “Other” employment category had approximately **32% higher odds**.

These estimates describe associations and relative odds. They do not establish causal effects.

### Predictive Model Performance

Results are reported from the final paper for the test set of **14,190 adults**. Precision, recall, and F1 refer to the MDE “Yes” class.

| Model | Accuracy | Precision | Recall | F1 score | Balanced accuracy | ROC-AUC |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **Logistic regression** | 0.600 | **0.167** | **0.660** | **0.266** | **0.626** | **0.671** |
| K-nearest neighbors | **0.859** | 0.141 | 0.055 | 0.079 | 0.507 | 0.542 |
| Decision tree | 0.573 | 0.154 | 0.641 | 0.248 | 0.603 | 0.634 |
| Random forest | 0.574 | 0.154 | 0.640 | 0.248 | 0.603 | 0.634 |

Logistic regression achieved the highest ROC-AUC, precision, recall, F1 score, and balanced accuracy among the four models.

It correctly identified **1,030 of 1,560 MDE cases**, but also produced **5,145 false positives**. Approximately one in six adults flagged by the model actually reported an MDE.

KNN achieved the highest accuracy among the four models but detected only **5.5% of MDE cases**. A classifier that always predicted “No” would achieve approximately **89% accuracy** on this test set, demonstrating why accuracy alone is insufficient for evaluating an imbalanced outcome.

## Technologies Used

| Area | Tools |
| --- | --- |
| Statistical analysis | R, pROC |
| Data preparation | pandas, NumPy |
| Statistical modeling | statsmodels, SciPy |
| Machine learning | scikit-learn |
| Class imbalance handling | imbalanced-learn, SMOTEN |
| Visualization | Matplotlib, seaborn, base R graphics |
| Development environment | Jupyter Notebook |

## Running the Project

### 1. Obtain the Data

Obtain the 2024 NSDUH public-use dataset and codebook from SAMHSA.

Make the source data available as:

```text
NSDUH_2024_full.csv
```

Place the file in the repository root and preserve the original source variable names. The scripts do not automatically download or convert the source data.

### 2. Run the R Analysis

The paper reports using **R 4.3.3**.

Install the required external R package:

```r
install.packages("pROC")
```

Set the working directory to the repository root and run:

```r
source("Statistical Analysis Codes.R")
```

After running the script, export the six analysis columns required by the Python notebook:

```r
write.csv(
  mydf_final[, c("MDE", "AGE3", "EDUC", "EMPLOY", "SEX", "MARITAL")],
  "mydf.csv",
  row.names = FALSE
)
```

**Export note:** The script’s existing final export writes `mydf`, which retains original source columns alongside the labeled variables. Run the command above to replace that output with the six-column dataset expected by the notebook. Including the additional source columns would change the notebook’s predictors.

### 3. Set Up Python

The notebook metadata records **Python 3.13.1**.

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on macOS or Linux:

```bash
source .venv/bin/activate
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install the required packages:

```bash
python -m pip install jupyterlab ipykernel pandas numpy scipy matplotlib seaborn scikit-learn statsmodels imbalanced-learn
```

Register the environment as a Jupyter kernel:

```bash
python -m ipykernel install --user --name nsduh-mde --display-name "Python (NSDUH MDE)"
```

Launch Jupyter:

```bash
python -m jupyter lab
```

### 4. Run the Notebook

1. Open `Predictive Modelling Codes.ipynb`.
2. Select the **Python (NSDUH MDE)** kernel.
3. Ensure `mydf.csv` is available in the notebook’s working directory.
4. Skip the initial five package-installation cells, which include environment-specific `mamba` commands.
5. Run the notebook from the imports cell onward in order.

## Outputs

The analysis produces:

- Descriptive frequency tables.
- MDE cross-tabulations.
- Chi-square test results.
- Crude and adjusted odds-ratio tables.
- Employment and demographic comparison charts.
- Classification reports.
- Confusion matrices.
- ROC curves.
- Confounding comparisons.
- Model fit and diagnostic results.

Most outputs display in the R session or notebook rather than being saved as separate files.

## Reproducibility Notes

- Reported results come from the final paper and saved notebook outputs; they have not been independently recomputed for this README.
- Dependency versions are not pinned.
- Exact predictions may vary across software versions, particularly for KNN because many adults share identical categorical profiles.
- The R script contains some older expected-value comments. Check actual output against the final paper; the implemented age variable contains eight adult categories.

## Limitations

- The cross-sectional design cannot establish whether employment status preceded an MDE.
- The analysis does not apply survey weights or account for NSDUH’s complex sampling design.
- Sample percentages should not be interpreted as nationally weighted prevalence estimates.
- Only five demographic predictors are included.
- The “Other” employment category combines heterogeneous groups.
- Predictive models are evaluated using a single train/test split.
- Low precision and modest discrimination limit individual-level prediction.

The models are exploratory research outputs and have not been validated for clinical use.

## Future Work

Potential extensions include:
- Adding income, physical health, disability, substance use, and other relevant predictors.
- Examining interactions between employment status, age, and sex.
- Using cross-validation and hyperparameter tuning.
- Comparing alternative approaches to class imbalance.
- Evaluating precision–recall curves and probability calibration after oversampling.

## Acknowledgments

This project uses the 2024 NSDUH public-use data released by SAMHSA.
