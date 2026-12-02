# Ames Housing Price Prediction

## Project Overview

This project uses multiple linear regression to predict residential sale prices using the Ames Housing dataset. The analysis focuses on creating an accurate and interpretable model based on home size, quality, age, amenities, and location.

## Business Question

How accurately can residential sale prices be predicted from a selected set of property characteristics, and which characteristics have the strongest relationships with price. 

## Dataset

The dataset contains 1,460 residential property sales from Ames, Iowa. The target variable is `SalePrice`. Fifteen predictors were initially selected based on their practical relationship with home value.

Two unusually large homes with unexpectedly low sale prices were removed as influential outliers, leaving 1,458 observations for analysis.

Dataset source: [House Prices: Advanced Regression Techniques](https://www.kaggle.com/competitions/house-prices-advanced-regression-techniques/data)

## Tools

- Python
- pandas
- NumPy
- statsmodels
- scikit-learn
- Matplotlib
- seaborn
- Jupyter Notebook

## Project Workflow

1. Selected 15 interpretable predictors.
2. Assessed missing values and duplicate records.
3. Explored sale-price distributions and feature relationships.
4. Removed two influential outliers.
5. Dummy encoded neighborhood and quality categories
6. Evaluated multicollinearity using variance inflation factors.
7. Fit an initial ordinary least squares regression model.
8. Applied group-based backward selection.
9. Evaluated the final model on held-out tests data.
10. Used HC3 robust standard errors after detecting heteroskedasticity.

## Feature Selection

The initial model included 15 conceptual predictors. Backward selection removed `FullBath`, `YearRemodAdd`, and `TotRmsAbvGrd` because they did not add statistically significant explanatory value after controlling for the remaining variables.

The final model retained:

- `OverallQual`
- `OverallCond`
- `GrLivArea`
- `TotalBsmtSF`
- `LotArea`
- `BedroomAbvGr`
- `GarageCars`
- `Fireplaces`
- `YearBuilt`
- `Neighborhood`
- `KitchenQual`
- `ExterQual`

## Model Performance

| Dataset | MAE | RMSE | R-squared |
|---|---:|---:|---:|
| Training | $18,287.82 | $27,351.06 | 0.8851 |
| Testing | $18,487.88 | $25,337.19 | 0.8838 |

The similar training and testing results indicate that the model generalized well to unseen homes.

### Prediction Accuracy

- 40.41% of test predictions were within $10,000 of the actual sale price
- 64.38% were within $20,000
- 82.19% were within $30,000
- The median absolute error was $13,149.31
- The median percentage error was 7.92%

## Key Findings

Holding the other variables constant

- Each additional square foot of living area was associated with approximately $68.89 in additional sale price
- Each additional square foot of basement area was associated with approximately $30.98 in additional sale price
- A one-point increase in overall quality was associated with approximately $7,908 in additional sale price
- A one-point increase in overall condition was associated with approximately $7,512 in additional sale price
- Each additional garage car space was associated with approximately $7,752 in additional sale price
- Excellent kitchen quality was associated with approximately $40,214 more than typical kitchen quality
- Excellent exterior quality was associated with approximately $34,988 more than typical exterior quality
- NoRidge and Stone Brook had some of the largest positive neighborhood effects relative to North Ames

The negative bedroom coefficient does not indicate that bedrooms generally reduce housing prices. After controlling the living area, it suggests that dividing the same amount of space into more bedrooms was associated with lower value.

## Regression Diagnostics

The final model did not show severe multicollinearity. The Durbin-Watson statistic was 1.96, indicating no meaningful residual autocorrelation.

The Breusch-Pagan and Jarque-Bera tests identified heteroskedasticity and non-normal residuals. HC3 robust standard errors were therefore used for coefficient tests and confidence intervals. The predictive metrics were not affected by this adjustment. 

## Limitation

The model produced its largest errors for unusual homes whose prices were not fully explained by the selected predictors. Variables related to sale condition, architectural style, garage quality, and additional amenities could improve predictions for these properties. The model also tended to have larger errors among higher-priced homes.

## Conclusion

The final multiple linear regression model explained 88.38% of the variation in test-set sale prices and achieved an average absolute error of approximately $18,488. The project demonstrates data preparation, exploratory analysis, categorical encoding, feature selection, regression diagnostics, robust statistical inference, and model evaluation.
