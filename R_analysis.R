## List of libraries
packages <- c("meta", "metafor", "readxl")

## Install if missing and load libraries
for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
  library(pkg, character.only = TRUE)
}

## Loading data
data <- read_excel("Book2data.xlsx")

## Running metacont with REML
mcont <- metacont(
  n.e = Tn, sd.e = Ts, mean.e = Tm,
  n.c = Cn, sd.c = Cs, mean.c = Cm,
  studlab = Study,
  sm = "MD",
  common = FALSE,
  random = TRUE,
  method.tau = "REML",
  data = data)

## Subgroup with diabetes
mcont.sub <- metacont(
  n.e = Tn, sd.e = Ts, mean.e = Tm,
  n.c = Cn, sd.c = Cs, mean.c = Cm,
  studlab = Study,
  sm = "MD",
  common = FALSE,
  random = TRUE,
  method.tau = "REML",
  subgroup = Sub,
  data = data
)

# Plots
## Simple forest and funnel plots with default settings
forest(mcont)
funnel(mcont)

## Forest and funnel plots with enhanced visuals
forest(mcont,
       leftcols = c("studlab", "n.e", "n.c"),
       leftlabs = c("Study", "Semaglutide", "Placebo"),
       rightcols = c("effect", "ci", "w.random"),
       rightlabs = c("MD", "95% CI", "Weight"),
       xlab = "Weight change (percentage points)",
       smlab = "",
       label.left = "Favours intervention",
       label.right = "Favours placebo",
       col.square = "steelblue4",
       col.square.lines = "steelblue4",
       col.diamond = "gray20",
       col.diamond.lines = "gray20",
       print.I2 = TRUE,
       print.tau2 = TRUE,
       print.pval.Q = TRUE,
       digits = 2,
       fontsize = 10,
       plotwidth = "8cm",
       xlim = "symmetric")

# Contour-enhanced funnel plot
meta::funnel(
  mcont.sub,
  xlab = "Mean difference (percentage points)",
  ylab = "Standard error",
  pch = 21,
  bg = "steelblue3",
  col = "steelblue4",
  cex = 1.4,
  
  # Contour enhancement
  contour = c(0.90, 0.95, 0.99),
  col.contour = c("gray90", "gray80", "gray70"),
  
  common = FALSE,
  random = TRUE,
  col.random = "gray30",
  
  legend = TRUE,
  backtransf = TRUE
)

legend(
  "topright",
  legend = c(
    "p < 0.01",
    "0.01 < p < 0.05",
    "0.05 < p < 0.10",
    "p > 0.10"
  ),
  fill = c("gray70", "gray80", "gray90", "white"),
  bty = "n",
  cex = 0.8
)

# Regtest, with forced k.min
metabias(mcont, method.bias = "linreg", k.min=5)

#with subgroups
## Simple forest and funnel plots with default settings
forest(mcont.sub)
funnel(mcont.sub)

## Forest and funnel plots with enhanced visuals
forest(mcont.sub,
       leftcols = c("studlab", "n.e", "n.c"),
       leftlabs = c("Study", "Semaglutide", "Placebo"),
       rightcols = c("effect", "ci", "w.random"),
       rightlabs = c("MD", "95% CI", "Weight"),
       xlab = "Weight change (percentage points)",
       smlab = "",
       label.left = "Favours intervention",
       label.right = "Favours placebo",
       col.square = "steelblue4",
       col.square.lines = "steelblue4",
       col.diamond = "gray20",
       col.diamond.lines = "gray20",
       print.I2 = TRUE,
       print.tau2 = TRUE,
       print.pval.Q = TRUE,
       digits = 2,
       fontsize = 10,
       plotwidth = "8cm",
       xlim = "symmetric")

# Contour-enhanced funnel plot
meta::funnel(
  mcont.sub,
  xlab = "Mean difference (percentage)",
  ylab = "Standard error",
  pch = 21,
  col = "steelblue4",
  bg = "steelblue3",
  col.random = "gray40",
  cex = 1.4,
  common = FALSE,
  random = TRUE
)
