# E-Commerce Shopper Behaviour — Analysis of Cart-Abandonment Indicators

## Problem
E-commerce teams need a clearer view of how shopper characteristics and device preferences relate to recorded cart-abandonment and purchase-conversion indicators. This project provides a descriptive analysis of shopper profiles. It does not measure a live checkout funnel or actual lost sales.

## Data
The project uses the **E-Commerce Shopper Behavior & Lifestyle** dataset, described as Amazon/Shopify-based and synthetic. The final notebook loads `e_commerce_shopper_behaviour_and_lifestyle.csv`. The analysed file contains **1,000,000 rows and 60 columns**, with one row per shopper profile and a unique `user_id`. The data includes age, numeric income level, device type, budgeting style, preferred product category, spend fields and recorded behavioural indicators. The CSV is large (about 250 MB), so it is not assumed to be stored in this repository.

## Tools
- **Python:** Pandas for data checks and summaries, Matplotlib for charts, and SciPy for Kruskal–Wallis tests.
- **SQL:** MySQL for data inspection, a cleaned view and segment-level aggregations.
- **Power BI:** Three-page dashboard for overview, customer behaviour, and device/product comparisons.
- **Jupyter Notebook / Kaggle:** Notebook environment for running the analysis with the large CSV.

## Method
The notebook checks dataset dimensions, required columns, missing values, duplicate rows, duplicate shopper IDs, blank text values, age ranges, binary flags and rate ranges. It creates a cleaned working copy without unnecessary row deletion. It calculates overall averages and compares abandonment and conversion indicators across age groups, income quartiles, budgeting styles, preferred categories and device groups. Kruskal–Wallis tests compare device-group distributions. Pearson correlations are used to explore selected numeric relationships. All rate fields are interpreted on the source 0–100 scale.

## Findings
The average recorded cart-abandonment indicator is **40.21%**, and the average purchase-conversion indicator is **50.00%**. Average monthly spend is **2,498.78 dataset units**, and average order value is **255.03 dataset units**; a currency was not confirmed. The highest device-group abandonment average is Mobile at **40.23%** and the lowest is Desktop at **40.17%**. Device tests are not statistically significant (abandonment p = **0.5900**; conversion p = **0.2688**). Sports has the highest preferred-category abandonment average (**40.30%**) and Books the lowest (**40.11%**). The strongest observed correlations with the abandonment indicator are impulse-buying score (**0.96**) and financial-decision stress (**0.94**). These are descriptive associations in synthetic data.

## Recommendations
Treat small segment differences as hypotheses, not proven causes. Use the results to plan controlled UX or messaging experiments only after real session/event data is available. Collect event timestamps, session IDs, checkout steps, cart values, SKU identifiers, traffic source and campaign data.

## Limitations
The data is synthetic and profile-level. It cannot show exact checkout exit stages, a true product-view-to-purchase funnel, actual abandoned-cart revenue, or causal effects. Preferred category is not the actual abandoned-cart item. The notebook identified **2,759 future-dated** `last_purchase_date` records relative to 30 December 2026; this field must not be described as an event-level shopping trend. Saved notebook outputs were used for this portfolio summary; the original 250 MB CSV was not independently rerun in this review.

## How to Run
1. Open the final `.ipynb` in Kaggle or Jupyter.
2. Add the dataset to the environment and update `file_path` to the CSV location.
3. Run the notebook from top to bottom and review the printed tables and tests.
4. For SQL, import the same CSV into the expected MySQL table (`projectdata.e_commerce`) and run the final SQL script.
5. Open the Power BI `.pbix`, confirm the data source path, refresh, and compare the displayed KPIs with the notebook outputs.

## Author
**Vikant Kumar** — Data Analyst portfolio project. Tools: Python, SQL, Power BI.
