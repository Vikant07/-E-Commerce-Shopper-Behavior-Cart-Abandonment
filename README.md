# E-Commerce Shopper Behaviour & Cart Abandonment Analysis

**End-to-end analytics project | Python · MySQL · Power BI**

This project explores shopper profiles and their cart-abandonment and purchase-conversion indicators using a synthetic e-commerce dataset. It examines segment differences across customer, device, and product-preference dimensions.

> **Important scope note:** Each row represents a synthetic shopper profile, not a timestamped website event. The dataset cannot reconstruct an actual session funnel, identify the exact item left in a cart, or measure lost abandoned-cart revenue.

## Business questions
- How do abandonment indicators vary across shopper segments?
- How do average abandonment and conversion indicators differ by age, income, device, and preferred category?
- How are spend and order-value fields distributed across abandonment groups?
- Which patterns should be tested with real event-level commerce data?

## Dataset
- Source: E-Commerce Shopper Behavior & Lifestyle dataset on Kaggle.
- Approximately one million synthetic shopper profiles, as described by the source project documentation.
- The raw CSV is not committed to this repository; download it from the dataset source and place it in the local data directory before running the notebook.

## Project assets
| Asset | Location |
|---|---|
| Python EDA notebook | [notebook/E_Commerce_Shopper_Behavior_Simple_EDA.ipynb](notebook/E_Commerce_Shopper_Behavior_Simple_EDA.ipynb) |
| MySQL analysis | [Sql/E_Commerce_Shopper_Behavior_MySQL_Workbench.sql](Sql/E_Commerce_Shopper_Behavior_MySQL_Workbench.sql) |
| Power BI report | [powerbi/Cart Abandonment Pattern Analysis.pbix](powerbi/Cart%20Abandonment%20Pattern%20Analysis.pbix) |
| Dashboard page 1 | [powerbi/page1.png](powerbi/page1.png) |
| Dashboard page 2 | [powerbi/page 2.png](powerbi/page%202.png) |
| Dashboard page 3 | [powerbi/page 3.png](powerbi/page%203.png) |
| Editable report | [report/Ecommerce_Shopper_Behavior_Analysis_Report (1).docx](report/Ecommerce_Shopper_Behavior_Analysis_Report%20(1).docx) |
| Executive presentation | [report/Ecommerce_Shopper_Behavior_Executive_Presentation.pptx](report/Ecommerce_Shopper_Behavior_Executive_Presentation.pptx) |

## Tools and workflow
1. Load and inspect the source dataset.
2. Validate data types, missing values, duplicates, and field definitions.
3. Clean and prepare columns for analysis.
4. Use Python for exploratory analysis and segment comparisons.
5. Use MySQL for business-focused aggregations and analytical queries.
6. Present selected KPIs and segment comparisons in Power BI.
7. Document interpretation, limitations, and follow-up questions.

## Interpretation and limitations
- The dataset is synthetic and does not describe verified customers or commercial outcomes.
- Profile-level fields are not clickstream events. Do not label the output as a measured checkout funnel.
- Do not multiply average monthly spend by abandonment rate and call it lost revenue; the required cart-item and transaction linkage is unavailable.
- Device and category differences are descriptive associations, not demonstrated causes.
- Validate any proposed intervention using event-level sessions, cart items, checkout steps, orders, and revenue data, ideally through a controlled experiment.

## Reproduce
1. Download the source CSV from Kaggle using the dataset link in the original project brief or source page.
2. Place the CSV in a local data directory and update the notebook input path.
3. Install the Python packages used by the notebook (at minimum pandas, numpy, and matplotlib; verify any additional imports).
4. Import the data into MySQL and adjust the SQL table name if needed.
5. Open the PBIX in Power BI Desktop and refresh the source connection.

## Next improvements
- Add a requirements.txt and a sample configuration for file paths.
- Add a data dictionary and a small reproducible sample dataset if licensing permits.
- Record SQL execution results and validate DAX measures in the PBIX.
- Add screenshots with descriptive filenames and a concise executive summary.

---
**Author:** Vikant Kumar
**Project type:** Synthetic e-commerce shopper behaviour analytics