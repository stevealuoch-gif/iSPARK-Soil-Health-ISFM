TASK #1: iSPARK Soil Health and ISFM Specialist Assignment
Project Overview

This repository contains the technical assignment for the iSPARK Soil Health and Integrated Soil Fertility Management (ISFM) Specialist role. The project models Soil Organic Carbon (SOC) dynamics in maize-based systems under different organic and mineral fertilizer scenarios, evaluates the model against target data, and presents a light economic investment case for smallholder farmers.
Study Area: Vihiga County, Kenya

Vihiga County was selected because it has the most robust coverage in the publicly available CAROB dataset (doi:10.7910/DVN/HE6CEM). Specifically, the dataset contains 400 complete maize records for Vihiga, all of which include yield data, manure type, and planting dates. This empirical foundation allows for a highly defensible calculation of carbon inputs compared to other counties with sparser data.
Repository Structure

    /R: Contains all the R scripts to reproduce the analysis.
        task1_data.R: Downloads, filters, and cleans the CAROB data.
        task2_soc_model.R: Runs the 10-year two-pool SOC model for three scenarios.
        task3_calibration.R: Calibrates the model parameters and runs sensitivity analysis.
    /data: Contains the cleaned, processed datasets (e.g., vihiga_maize_clean.csv). Note: The full raw CAROB snapshot is not committed.
    /outputs: Contains the generated figures (.png) and tables (.csv).
    technical_note.md: The full 3-page technical report (Data, Methods, Results, Limitations).
    investment_case.md: The half-page economic analysis.
    AI_USE.md: Documentation of how Gen-AI tools were used for this assignment.
    renv.lock: Records the exact package versions used for reproducibility.

How to Run the Analysis

    Clone this repository to your local machine.
    Open the .Rproj file in RStudio.
    Restore the package environment by running renv::restore() in the console.
    Run the scripts in the /R folder in sequential order:
        source("R/task1_data.R")
        source("R/task2_soc_model.R")
        source("R/task3_calibration.R")

What I Would Do With More Time

If I had more time, I would:

    Use Empirical SOC Data: The current model calibration relies on a literature-derived target because CAROB lacks a continuous 10-year field time series. I would use spatial soil sampling (e.g., from iSDAsoil) to establish a more precise local baseline.
    Climate Modifiers: Integrate daily weather data from NASA POWER to apply a climate modifier (xi parameter in SoilR) to the decomposition rates, accounting for seasonal rainfall variability in Vihiga.
    Economic Modeling: Expand the investment case to include a full stochastic Monte Carlo simulation to account for price volatility and rainfall risk