# AI-Assisted-Financial-Literacy-Tool-for-First-Time-Investors
This project is a simple R-based financial literacy tool designed to help first-time investors understand how risk tolerance, investment horizon, and asset allocation affect expected returns and volatility.  The project focuses on education and decision-making, not stock prediction, making it suitable for beginners and academic evaluation.
🎯 Objectives
Help users understand risk vs return
Demonstrate portfolio allocation logic
Build financial intuition using real market behavior
Encourage hands-on learning through parameter changes

🧠 How It Works
Users can modify:
Risk level: Low / Medium / High
Investment horizon: Short-term vs long-term
Based on the inputs, the model:
Allocates assets (Stocks, Bonds, Cash)
Calculates expected monthly returns
Measures portfolio volatility
Generates an easy-to-understand interpretation

🛠 Tools & Technologies
R
RStudio
Financial time-series concepts
Descriptive statistics
(No API keys required)

▶️ How to Use This Project
Download the .R file from this repository
Open it in RStudio
Modify the investor profile, for example:
investor_profile("Low", 3)
You can change:
Risk level → "Low", "Medium", "High"
Investment horizon → 3, 5, 10 (years)
Click Run
Review the output to understand risk and expected returns

📈 Sample Output
Asset allocation percentages
Expected monthly return
Portfolio risk (volatility)
Plain-language financial interpretation

🚀 Future Improvements
Convert into an interactive Shiny web application
Add inflation and macroeconomic indicators
Include international asset diversification
Improve visualization and reporting
