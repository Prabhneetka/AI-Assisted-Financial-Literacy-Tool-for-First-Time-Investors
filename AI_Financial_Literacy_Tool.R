########################################################
# AI-Assisted Financial Literacy Tool
# Author: Your Name
# Description: Helps first-time investors understand
# risk, asset allocation, and expected returns
########################################################

# -------------------------------
# STEP 1: Investor Profiling
# -------------------------------

investor_profile <- function(risk_level, time_horizon_years) {
  
  if (risk_level == "Low" && time_horizon_years < 5) {
    return("Conservative Investor")
  }
  
  if (risk_level == "Medium" && time_horizon_years >= 5) {
    return("Balanced Investor")
  }
  
  if (risk_level == "High" && time_horizon_years >= 7) {
    return("Growth Investor")
  }
  
  return("Balanced Investor")
}

# -------------------------------
# STEP 2: Asset Allocation Engine
# -------------------------------

asset_allocation <- function(investor_type) {
  
  if (investor_type == "Conservative Investor") {
    return(data.frame(
      Asset = c("Stocks", "Bonds", "Cash"),
      Allocation_Percent = c(20, 60, 20)
    ))
  }
  
  if (investor_type == "Balanced Investor") {
    return(data.frame(
      Asset = c("Stocks", "Bonds", "Cash"),
      Allocation_Percent = c(50, 40, 10)
    ))
  }
  
  if (investor_type == "Growth Investor") {
    return(data.frame(
      Asset = c("Stocks", "Bonds", "Cash"),
      Allocation_Percent = c(80, 15, 5)
    ))
  }
}

# -------------------------------
# STEP 3: Risk & Return Estimation
# -------------------------------

# Install once if not installed
# install.packages("quantmod")

library(quantmod)

# Fetch real market data
getSymbols(c("SPY", "TLT"), src = "yahoo")

# Monthly returns
stock_returns <- monthlyReturn(Cl(SPY))
bond_returns  <- monthlyReturn(Cl(TLT))

# Expected return & risk
stock_mean <- mean(stock_returns, na.rm = TRUE)
stock_risk <- sd(stock_returns, na.rm = TRUE)

bond_mean <- mean(bond_returns, na.rm = TRUE)
bond_risk <- sd(bond_returns, na.rm = TRUE)

risk_return_table <- data.frame(
  Asset = c("Stocks", "Bonds"),
  Expected_Return = c(stock_mean, bond_mean),
  Risk = c(stock_risk, bond_risk)
)

# -------------------------------
# STEP 4: Plain-English Explanation
# -------------------------------

explain_risk <- function(asset, expected_return, risk) {
  
  if (risk > 0.04) {
    risk_level <- "high"
  } else {
    risk_level <- "moderate"
  }
  
  paste(
    asset, "have an average monthly return of",
    round(expected_return * 100, 2), "% with",
    risk_level, "volatility. This means returns can fluctuate significantly in the short term."
  )
}

# -------------------------------
# STEP 5: Example Run (User Demo)
# -------------------------------

# User inputs
risk_level <- "Low"
time_horizon <- 3

# Run tool
type <- investor_profile(risk_level, time_horizon)
allocation <- asset_allocation(type)

print("Investor Type:")
print(type)

print("Recommended Asset Allocation:")
print(allocation)

print("Risk & Return Summary:")
print(risk_return_table)

print("Plain English Explanation:")
print(explain_risk("Stocks", stock_mean, stock_risk))
