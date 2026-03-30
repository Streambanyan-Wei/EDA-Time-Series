# Time Series EDA and Modelling: TLB & TFR

## Overview
This project presents an exploratory data analysis (EDA) and time series modelling of Total Live Births (TLB) and Total Fertility Rate (TFR). The objective is to understand the underlying patterns of the data and build appropriate models for analysis.

## Data Description
The dataset contains annual observations of:
- Total Live Births (TLB)
- Total Fertility Rate (TFR)

The data was originally provided in a wide format and was reorganised in Excel to facilitate easier extraction and analysis.

## Data Preparation
The data was imported into R using `read.csv()`. Relevant columns were selected and renamed for clarity:
- `DataSeries` → `Year`
- `Total Live Births` → `TLB`
- `Total Fertility Rate` → `TFR`

Both series were converted into `tsibble` format with `Year` as the index variable.

## Exploratory Data Analysis
The following analyses were conducted:
- Time series plots to observe overall trends
- Autocorrelation Function (ACF) plots to examine serial dependence
- Partial Autocorrelation Function (PACF) plots to identify model order
- STL decomposition to separate trend and remainder components

The ACF plots indicated strong autocorrelation and non-stationarity. PACF suggested a possible AR(1) structure.

## Transformation and Stationarity
To achieve stationarity, first-order differencing was applied to both series.  
The differenced series showed more stable mean and reduced trend, making them suitable for modelling.

## Model Development
Based on the ACF and PACF analysis, an ARIMA(1,1,0) model was fitted for both TLB and TFR.

## Model Evaluation
The fitted values were compared with the observed data:
- The model captures the overall trend effectively
- TFR shows a better fit due to its smoother behaviour
- Some deviations remain in TLB during periods of high variability

## Files
- `EDA.R`: R script containing all analysis and modelling steps
- `BirthsAndFertilityRatesAnnual.csv`: dataset used in this project

## Conclusion
The ARIMA(1,1,0) model provides a reasonable representation of both time series, particularly in capturing long-term trends. Further improvements could be made by exploring alternative model specifications.

## Author
Xirong Wei
