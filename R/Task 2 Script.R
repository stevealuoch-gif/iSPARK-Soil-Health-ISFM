# ============================================================
# Task 2: Basic SOC Model (Vihiga County)
# Purpose: Simulate 10-year SOC dynamics for three scenarios
#          using a two-pool first-order model (SoilR package)
# ============================================================

# ---- 0. Load required packages ----
library(SoilR)      # For the two-pool carbon model
library(ggplot2)    # For plotting
library(dplyr)      # For data manipulation
library(tidyr)      # For reshaping data

# ---- 1. Set Initial Parameters ----
# Simulation time: 10 years
years <- 10
time_steps <- seq(0, years, by = 0.1) 

# Initial SOC (C0):
# Literature for western Kenya 0-20cm topsoil: ~25 t C/ha = 2.5 kg C/m2
C0_total <- 2.5 
# Split 50/50 between fast and slow pools
C0 <- c(Fast = C0_total * 0.5, Slow = C0_total * 0.5)

# Decomposition rates (k) in yr^-1
# Standard values for tropical agricultural soils
k_fast <- 0.5   # Fast pool breaks down quickly
k_slow <- 0.02  # Slow pool is recalcitrant
ks <- c(k_fast, k_slow)

# Partitioning coefficient (gam):
# Proportion of new carbon entering the fast pool (30%)
gam <- 0.3 

# ---- 2. Define Scenario Carbon Inputs ----
# Annual carbon inputs in kg C / m2 / yr
# Scenario A: 90N:60P only (mineral fertilizer) - roots only
input_A <- 0.10 

# Scenario B: 4 t/ha Manure only - manure (0.04) + low root residue (0.04)
input_B <- 0.08 

# Scenario C: 4 t/ha Manure + 90N:60P - manure (0.04) + high root residue (0.16)
input_C <- 0.20 

# ---- 3. Define the Model Function ----
# We wrap the model in a function so it is easy to run and reuse
run_soc_model <- function(input_rate, scenario_name) {
  
  # TwopParallelModel from SoilR
  # In = input rate, ks = decomposition rates, C0 = initial pools
  mod <- TwopParallelModel(
    t = time_steps, 
    ks = ks, 
    C0 = C0, 
    In = input_rate, 
    gam = gam, 
    xi = 1  # xi=1 means no external climate modifier for simplicity
  )
  
  # Extract carbon in both pools and sum them
  C_pools <- getC(mod)
  total_soc <- rowSums(C_pools)
  
  # Return as a dataframe for plotting
  data.frame(
    Year = time_steps, 
    SOC_kg_m2 = total_soc, 
    Scenario = scenario_name
  )
}

# ---- 4. Run the Three Scenarios ----
res_A <- run_soc_model(input_A, "A: 90N:60P Fertilizer Only")
res_B <- run_soc_model(input_B, "B: 4 t/ha Manure Only")
res_C <- run_soc_model(input_C, "C: 4 t/ha Manure + 90N:60P")

# Combine all results into one dataframe
results_all <- bind_rows(res_A, res_B, res_C)

# ---- 5. Plot the Results ----
# We create a clean, professional line graph
p <- ggplot(results_all, aes(x = Year, y = SOC_kg_m2, color = Scenario)) +
  geom_line(linewidth = 1.2) +
  labs(
    title = "10-Year Soil Organic Carbon (SOC) Dynamics in Vihiga",
    subtitle = "Simulated using a two-pool first-order model (SoilR)",
    x = "Years",
    y = "Total SOC (kg C / m²)  [Note: 1 kg/m² = 10 t/ha]",
    color = "Management Scenario"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom") +
  scale_color_manual(values = c("red", "orange", "darkgreen"))

# Display the plot in RStudio
print(p)

# ---- 6. Save Outputs ----
# Save the plot as an image for the /outputs folder
ggsave("outputs/task2_soc_scenarios.png", plot = p, width = 8, height = 5, dpi = 300)

# Save the underlying data as a CSV for Task 3
write.csv(results_all, "outputs/task2_soc_simulation_results.csv", row.names = FALSE)

cat("Task 2 complete. Plot and data saved to /outputs.\n")
