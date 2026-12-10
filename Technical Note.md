[03:24, 12/10/2026] ERICKO: Task 1. Data assembly and quality check (about 3 hours)
Extract the shortlisted datasets from the snapshot and harmonize the variables you need:
treatments, organic input type and rate, maize yield, SOC, location and dates. Attach soil and
climate covariates where useful. Write a short data inventory covering datasets, sites, years,
treatments and variables, plus coverage of your chosen county. List the data quality issues you
find and how you handled each one.
[03:25, 12/10/2026] ERICKO: Technical Note#1. Data Assembly and Quality Check

County Selection: Vihiga County was selected because the CAROB survey dataset (doi:10.7910/DVN/HE6CEM) contains a robust sample of 400 maize records with complete yield, manure type, and planting date data. This provides a highly defensible empirical foundation for modeling organic amendments.

Data Inventory: The cleaned dataset includes variables for maize yield (yield), organic input type (OM_type), organic input rate (OM_amount), and mineral fertilizer rates (N_fertilizer, P_fertilizer). The dataset provides strong coverage for Vihiga, with 400 total records.

Data Quality and Handling:

    Yield and Manure Type: 100% complete (400/400 records).
    Manure Rate: 356 out of 400 records (89%) have a recorded manure rate. Missing rates were treated as zero or excluded from rate-specific calculations.
    SOC Baseline: The dataset does not contain measured SOC. As permitted by the assignment, we use a literature-derived initial SOC of 25 t C/ha for western Kenya. This is a key limitation, but it will be accounted for in the sensitivity analysis.
    Dates: planting_date is 100% complete, which will allow us to structure the 10-year time series.