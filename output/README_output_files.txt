Output files for crab fishing power manuscript

Each .rda file contains models, data sets, and results from fitting models to a specific subset of the data. Models fit to a specific subset have two-fold cross validation results, whereas fits to all data do not.

Data and Identifiers
-   dat: The primary dataset used for model training.
-   dat_oos: An independent out-of-sample dataset used for model validation.
-   contrast_name: A label identifying the specific data contrast being analyzed. (e.g. 1998FitVsOther for models in which validation is against data from 1995 and 2021 to 2024).
-   subset_name: A label identifying the data subset (e.g. 1998 for models fitted to 1998 data).
-   common_name: The common name of the species analyzed, including sex or life stage.
________________________________________
Fitted models and results by structural category
The output contains four sub-lists, each dedicated to a specific statistical modeling framework:
1. ols_results (Ordinary Least Squares)
Contains linear models fitted to the log-ratio of catch-per-unit-effort (CPUE).
-   models: A list of all fitted OLS models.
-   best_model: The OLS model object identified as the best fit.
-   aic_table: A table comparing Akaike Information Criterion values.
-   loocv_table: Leave-one-out cross-validation metrics.
-   cor_test: Correlation tests between model residuals and CPUE predictors.
-   anderson_darling: Normality test results for model residuals.
-   kurtosis: A measure of the "tailedness" of the residual distribution.
-   fpc: A table containing bias-corrected catch-ratio estimates.
2. ccr_results (catch comparison rate proportions models)
Contains glmmTMB models using binomial and beta-binomial families.
-   models: A list of various binomial and beta-binomial model objects.
-   best_model: The specific CCR model object identified as the best fit.
-   aic_table: Model selection table based on AIC.
-   loocv_table: Performance metrics calculated via cross-validation.
3. lognormal_results 
Contains models assuming a log-normal distribution for CPUE ratios.
-   models: A list of fitted log-normal model objects.
-   aic_table: Comparison of AIC and convergence checks.
-   loocv_table: Cross-validation results for this model group.
4. count_results
Contains count-based glmmTMB models (Poisson and Negative Binomial).
-   models: A list of several Poisson and Negative Binomial model objects.
-   aic_table: Selection metrics for all count-based models.
-   loocv_table: Cross-validation metrics for identifying predictive performance.
________________________________________
Performance and Diagnostic Summaries
-   dharma_results: Simulated residuals for every fitted model used for assessing model assumptions.
-   loocv_table: A consolidated table comparing cross-validation metrics across all modeling frameworks.
-   aic_table: A consolidated table comparing AIC, parameters, and convergence across all models.
-   oos_table: Summary of model performance when applied to the out-of-sample data32.
-   converged_table: A filtered summary identifying which models passed all convergence checks.
-   p_heteroskedasticity: A ggplot2 object visualizing the variance of residuals against predictors.
