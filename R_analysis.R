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
  mcont,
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

# Regtest, with forced k.min
rma <- escalc(measure = "SMD", 
              n1i = Tn, x1i = Tn, m1i = Tm, sd1i = Ts,
              n2i = Cn, x2i = Cn, m2i = Tm, sd2i = Cs,
              data = data)
res <- rma(yi, vi, data=rma)
regtest(res)

metabias(mcont, method.bias = "linreg", k.min=5)
