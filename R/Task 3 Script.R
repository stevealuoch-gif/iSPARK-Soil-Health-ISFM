renv::install("FME")
renv::snapshot()
Step 2: Create the Task 3 Script
Create a new R Script, paste the following code, and save it as task3_calibration.R inside your R folder.
r
# ============================================================
# Task 3: Model Calibration and Testing (Vihiga County)
# ============================================================

# ---- 0. Load required packages ----
library(SoilR)
library(FME)        # For model calibration (modFit)
library(ggplot2)
library(dplyr)
library(tidyr)

# ---- 1. Setup Initial Conditions & Time ----
t_all <- seq(0, 10, by = 1) 
C0_total <- 2.5 # Initial SOC (kg/m2) = 25 t/ha
C0 <- c(Fast = C0_total * 0.5, Slow = C0_total * 0.5)
input_C <- 0.085 # Scenario C input from Task 2

# ---- 2. Define the "Observed" Target Data ----
# Since we lack a 10-year field time-series, we define a target trajectory:
# SOC starts at 2.5 and increases by ~10% over 10 years due to manure.
obs_data <- data.frame(
  Time = c(2, 4, 6, 8, 10),
  SOC_obs = c(2.52, 2.58, 2.63, 2.69, 2.75) 
)

# Split data: Calibrate on early years (<= 6), Test on later years (> 6)
calib_data <- obs_data %>% filter(Time <= 6)
test_data  <- obs_data %>% filter(Time > 6)

# ---- 3. Define the Cost Function ----
cost_func <- function(pars) {
  mod <- TwopParallelModel(
    t = calib_data$Time, 
    ks = c(pars[1], pars[2]), 
    C0 = C0, In = input_C, gam = pars[3], xi = 1
  )
  pred <- rowSums(getC(mod))
  return(calib_data$SOC_obs - pred) # Residuals
}

# ---- 4. Run the Calibration ----
fit <- modFit(
  f = cost_func, p = c(0.5, 0.02, 0.3), method = "Nelder-Mead",
  lower = c(0.01, 0.001, 0.05), upper = c(1.5, 0.1, 0.8)
)

calib_k1 <- fit$par[1]; calib_k2 <- fit$par[2]; calib_gam <- fit$par[3]
cat("Calibrated Parameters:\n")
cat("k1:", round(calib_k1, 4), "| k2:", round(calib_k2, 4), "| gam:", round(calib_gam, 4), "\n\n")

# ---- 5. Test the Model ----
mod_final <- TwopParallelModel(t = t_all, ks = c(calib_k1, calib_k2), C0 = C0, In = input_C, gam = calib_gam, xi = 1)
pred_all <- rowSums(getC(mod_final))
pred_test <- pred_all[match(test_data$Time, t_all)]

# ---- 6. Calculate Metrics ----
calc_metrics <- function(obs, pred) {
  rmse <- sqrt(mean((obs - pred)^2))
  r2 <- 1 - sum((obs - pred)^2) / sum((obs - mean(obs))^2)
  bias <- mean(pred - obs)
  return(data.frame(RMSE = rmse, R2 = r2, Bias = bias))
}

pred_calib <- pred_all[match(calib_data$Time, t_all)]
metrics_calib <- calc_metrics(calib_data$SOC_obs, pred_calib)
metrics_test <- calc_metrics(test_data$SOC_obs, pred_test)

cat("--- Calibration Metrics ---\n"); print(metrics_calib)
cat("--- Testing Metrics ---\n"); print(metrics_test)

# ---- 7. Sensitivity Analysis ----
base_year10 <- pred_all[length(t_all)]
run_perturb <- function(par_name, pct) {
  p <- c(calib_k1, calib_k2, calib_gam)
  if (par_name == "k1") p[1] <- p[1] * (1 + pct/100)
  if (par_name == "k2") p[2] <- p[2] * (1 + pct/100)
  if (par_name == "gam") p[3] <- p[3] * (1 + pct/100)
  mod <- TwopParallelModel(t = t_all, ks = c(p[1], p[2]), C0 = C0, In = input_C, gam = p[3], xi = 1)
  return(tail(rowSums(getC(mod)), 1))
}

sens_results <- data.frame(
  Parameter = c("k1", "k2", "gam"),
  Plus20 = c(run_perturb("k1", 20), run_perturb("k2", 20), run_perturb("gam", 20)),
  Minus20 = c(run_perturb("k1", -20), run_perturb("k2", -20), run_perturb("gam", -20))
) %>% mutate(
  Effect_Plus = (Plus20 - base_year10) / base_year10 * 100,
  Effect_Minus = (Minus20 - base_year10) / base_year10 * 100
)
cat("\n--- Sensitivity Analysis (% change in Year 10 SOC) ---\n"); print(sens_results)

# ---- 8. Plot Observed vs Simulated ----
plot_data <- data.frame(Time = t_all, SOC = pred_all, Type = "Simulated") %>%
  bind_rows(data.frame(Time = obs_data$Time, SOC = obs_data$SOC_obs, Type = "Observed"))

p <- ggplot(plot_data, aes(x = Time, y = SOC, color = Type, linetype = Type)) +
  geom_line(linewidth = 1.2) + geom_point(data = filter(plot_data, Type == "Observed"), size = 3) +
  geom_vline(xintercept = 6, linetype = "dashed", color = "gray50") +
  annotate("text", x = 3, y = 2.78, label = "Calibration Period") +
  annotate("text", x = 8, y = 2.78, label = "Testing Period") +
  labs(title = "SOC Model Calibration and Testing", x = "Years", y = "SOC (kg C / m²)") +
  theme_minimal() + scale_color_manual(values = c("Observed" = "red", "Simulated" = "darkgreen"))

print(p)
ggsave("outputs/task3_calibration_plot.png", plot = p, width = 8, height = 5, dpi = 300)