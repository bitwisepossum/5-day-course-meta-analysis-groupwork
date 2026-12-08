## Loading libraries
library(tidyverse)
library(meta)
library(metafor)
library(dmetar)
library(openxlsx)

# Read data & calculate SE
data <- read.xlsx("data_extract.xlsx") |> 
  mutate(se = (upper-lower)/(2*qnorm(0.975)))

# Data sanity check
stopifnot(
  nrow(data) >= 2,
  all(data$outcome %in% c("pct", "kg")),
  all(is.finite(data$md)),
  all(is.finite(data$se) & data$se > 0))

# Analysis
m.gen <- meta::metagen(
  md,
  se,
  studlab = author,
  data = data,
  sm = "MD")

# Plots
meta::forest(m.gen,
             leftlabs = c("Authors", "Dose (mg/week", "Duration (weeks)"),
             leftcols = c("studlab", "dose_mg_week", "weeks"),
             rightlabs = c("MD", "95% CI", "weight"),
             rightcols = c("effect", "ci", "w.random"),
             print.I2 = TRUE, print.tau2 = TRUE, print.pval.q=TRUE)
