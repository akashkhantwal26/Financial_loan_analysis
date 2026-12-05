FINANCIAL ANALYSIS LOAN PORTFOLIO DATA ANALYSIS PROJECT


PROJECT OVERVIEW

Financial Analysis is an end-to-end data analysis project focused on
understanding a loan portfolio, measuring lending performance,
identifying credit-risk patterns, and translating the findings into
business actions.

The project uses SQL for querying and analysis, Excel for data
exploration and pivot-table analysis, and dashboards/reports to
communicate insights.

PROJECT OBJECTIVES

-   Understand overall loan volume, amount distributed, and repayment
    status.
-   Identify risk patterns across credit grades, loan terms, and
    borrower income/DTI segments.
-   Analyse loan purpose and customer borrowing behaviour.
-   Compare loan performance across U.S. states.
-   Track monthly lending activity and portfolio growth.
-   Present practical recommendations to support better lending
    decisions.

PROJECT FILES

1.  CSV Analysis File.csv Source dataset containing 38,576 loan records
    and 24 columns.

2.  Sql Analysis.sql SQL queries for portfolio KPIs, loan status,
    credit-grade risk, income groups, loan purpose, geographic
    performance, loan terms, DTI, monthly trends, and borrower risk
    scoring.

3.  Excel Analysis.xlsx Excel workbook containing the cleaned/working
    loan data and a Pivot Tables sheet for summarising geographic and
    credit-grade performance.

4.  Dashboards.pdf Visual report with portfolio KPIs,
    growth trends, credit-risk analysis, customer/loan-purpose analysis,
    geographic insights, and action plan.

5.  Business Problems And Solutions.docx Business-focused problem
    statements, recommendations, and expected outcomes based on the
    analysis.

DATASET SUMMARY

-   Total records: 38,576 loans
-   Dataset fields: 24 columns
-   Unique loan IDs: 38,576
-   Issue-date period: 01 Jan 2021 – 12 Dec 2021
-   Geographic coverage: U.S. states
-   Key fields include: loan amount, loan status, interest rate, annual
    income, DTI, grade, sub-grade, loan term, purpose, state, and
    payments.

ANALYSIS WORKFLOW

STEP 1 - DATA UNDERSTANDING - Load the CSV dataset and inspect its rows,
columns, and data types. - Understand key fields such as loan_status,
loan_amount, grade, term, purpose, annual_income, dti, and issue_date.

STEP 2 - DATA PREPARATION & QUALITY CHECKS - Review missing values,
duplicate IDs, date fields, and numeric values. - Confirm date formats
and check for non-positive loan amounts or invalid DTI. - The report
records 1,438 missing employment-title values (3.7%), no duplicate loan
IDs, and no missing parsed dates across four date fields.

STEP 3 - SQL ANALYSIS - Calculate total loans, total loan amount,
average loan size, and status mix. - Compare Fully Paid, Charged Off,
and Current loans. - Analyse charge-off rates by credit grade, income
group, and DTI group. - Compare loan purpose, loan term, and U.S. state
performance. - Aggregate monthly originations and calculate
month-over-month trends. - Build a rule-based borrower risk score using
available borrower and loan attributes.

STEP 4 - EXCEL ANALYSIS - Review the loan data in the Excel workbook. -
Use pivot tables to summarise geographic and credit-grade performance. -
Compare loan counts and average loan amounts across categories. - Use
the summaries to support the findings and dashboard reporting.

STEP 5 - DASHBOARDS & BUSINESS INSIGHTS - Review portfolio KPIs and
loan-status distribution. - Visualise monthly lending activity and
credit-grade risk. - Compare loan purposes, loan terms, and state-level
performance. - Convert the findings into practical recommendations for
management.

KEY FINDINGS

PORTFOLIO PERFORMANCE - Loans analysed: 38,576 - Total originated
principal: $435.8 million - Reported total payments: $473.1 million -
Fully Paid: 83.3% - Charged Off: 13.8% - Current: 2.8% - Average loan
size: $11,296 - Weighted interest rate: 12.8% - Average debt-to-income
ratio: 13.3%

CREDIT RISK - Grade A charge-off rate: 5.7% - Grade E charge-off rate:
24.8% - Grade G charge-off rate: 31.3% - 36-month loan charge-off rate:
10.7% - 60-month loan charge-off rate: 22.3%

LOAN PURPOSE - Debt consolidation is the largest segment, representing
$232.5 million or 53.3% of originated principal. - Small-business loans
show a 25.6% charge-off rate. - Credit-card loans show a 10.2%
charge-off rate.

GEOGRAPHIC PERFORMANCE - California has the largest originated
principal: $78.5 million. - Texas has an observed charge-off rate of
11.3%. - New York has an observed charge-off rate of 12.6%. - Florida
has an observed charge-off rate of 17.3%.

LENDING GROWTH - Monthly originated principal increased from $25.0
million in January to $54.0 million in December 2021.

BUSINESS PROBLEMS & RECOMMENDATIONS

1.  HIGHER LOAN CHARGE-OFFS Review higher-risk grades, validate borrower
    income and affordability, and apply appropriate exposure limits.

2.  DIFFERENCES BETWEEN STATES Monitor states with above-portfolio
    charge-off rates. Evaluate growth opportunities in Texas and New
    York only after checking unit economics and applicable state
    requirements.

3.  DIFFERENCES BY LOAN PURPOSE Monitor the small-business segment
    closely. Consider controlled tests in lower-charge-off segments,
    while assessing margin and acquisition costs.

4.  LONGER LOAN TERMS Review affordability, pricing, and approval rules
    for 60-month loans. Compare performance using sufficiently mature
    loan cohorts.

5.  INCOMPLETE PROFITABILITY INFORMATION Track outstanding principal,
    payment allocation, recoveries, funding costs, and servicing costs
    to measure actual financial performance.

TOOLS & TECHNIQUES

-   SQL: Aggregations, CASE statements, CTEs, window functions, ranking,
    date-based analysis, and risk segmentation.
-   Microsoft Excel: Data review, pivot tables, and category
    comparisons.
-   Tableau for: Data visualisation, KPI summaries, charts, dashboards, and a U.S.
    state-level geographic view.
-   Business analysis: Problem identification, interpretation, and
    recommendation development.

HOW TO EXPLORE THIS PROJECT

1.  Start with “Dashboards And Information.pdf” for the main findings
    and visual summaries.
2.  Open “CSV Analysis File.csv” to inspect the original loan records.
3.  Review “Sql Analysis.sql” to understand the queries used for
    analysis.
4.  Explore “Excel Analysis.xlsx” for the working data and pivot tables.
5.  Read “Business Problems And Solutions.docx” for the business
    interpretation and recommended actions.

IMPORTANT NOTES & LIMITATIONS

-   The CSV does not explicitly specify the currency. The report
    displays monetary values as USD for readability; confirm the
    currency before external or operational use.
-   Reported total_payment is a cumulative payment field. It must not be
    treated as revenue, interest income, or profit.
-   The dataset does not include funding costs, servicing costs, payment
    allocation, recoveries, outstanding principal, or
    loss-given-default. Therefore, net profit, ROI, margin, and true net
    credit loss cannot be calculated from these files.
-   Charge-off rates are descriptive status-based measures. Recent loans
    may have had less time to mature, so monthly cohorts are not
    directly comparable as fully matured default rates.
-   The analysis is descriptive and rule-based; it is not a validated
    predictive credit-risk model and does not establish causation.

PROJECT OUTCOME

This project demonstrates a complete analytical workflow: understanding
loan data, querying it with SQL, exploring it in Excel, presenting
results through dashboards, and converting findings into actionable
business recommendations.

FINANCIAL ANALYSIS | PROJECT README END
Displaying README.txt.
