-- ================================================================
-- E-COMMERCE SHOPPER BEHAVIOUR
-- SQL analysis aligned with the final Python notebook
-- MySQL 8.0+ | Basic to Intermediate level
-- Source table: projectdata.e_commerce
-- ================================================================

USE projectdata;

-- IMPORTANT MEASUREMENT RULES
-- 1. One row represents one shopper (verified in the Python notebook).
-- 2. The source rate fields use a 0-100 scale. Keep that scale in SQL.
-- 3. Do not multiply or divide the rate fields when calculating averages.
-- 4. income_level is a numeric income amount, not a category code.
-- 5. The dataset is synthetic shopper-profile data, not event-level data.
-- 6. Preferred category is not necessarily the category in an abandoned cart.


-- ================================================================
-- STEP 1: CHECK THE SOURCE TABLE
-- ================================================================

-- Query 1: Check total rows and unique shoppers.
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT user_id) AS unique_shoppers
FROM projectdata.e_commerce;

-- Query 2: Check whether any shopper ID appears more than once.
SELECT
    user_id,
    COUNT(*) AS record_count
FROM projectdata.e_commerce
WHERE user_id IS NOT NULL
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY record_count DESC
LIMIT 20;

-- Query 3: Check missing values across all 60 columns, matching Python df.isnull().sum().
SELECT
    SUM(user_id IS NULL) AS missing_user_id,
    SUM(age IS NULL) AS missing_age,
    SUM(gender IS NULL) AS missing_gender,
    SUM(country IS NULL) AS missing_country,
    SUM(urban_rural IS NULL) AS missing_urban_rural,
    SUM(income_level IS NULL) AS missing_income_level,
    SUM(employment_status IS NULL) AS missing_employment_status,
    SUM(education_level IS NULL) AS missing_education_level,
    SUM(relationship_status IS NULL) AS missing_relationship_status,
    SUM(has_children IS NULL) AS missing_has_children,
    SUM(household_size IS NULL) AS missing_household_size,
    SUM(occupation IS NULL) AS missing_occupation,
    SUM(ethnicity IS NULL) AS missing_ethnicity,
    SUM(language_preference IS NULL) AS missing_language_preference,
    SUM(device_type IS NULL) AS missing_device_type,
    SUM(weekly_purchases IS NULL) AS missing_weekly_purchases,
    SUM(monthly_spend IS NULL) AS missing_monthly_spend,
    SUM(cart_abandonment_rate IS NULL) AS missing_cart_abandonment_rate,
    SUM(review_writing_frequency IS NULL) AS missing_review_writing_frequency,
    SUM(average_order_value IS NULL) AS missing_average_order_value,
    SUM(preferred_payment_method IS NULL) AS missing_preferred_payment_method,
    SUM(coupon_usage_frequency IS NULL) AS missing_coupon_usage_frequency,
    SUM(loyalty_program_member IS NULL) AS missing_loyalty_program_member,
    SUM(referral_count IS NULL) AS missing_referral_count,
    SUM(product_category_preference IS NULL) AS missing_product_category_preference,
    SUM(shopping_time_of_day IS NULL) AS missing_shopping_time_of_day,
    SUM(weekend_shopper IS NULL) AS missing_weekend_shopper,
    SUM(impulse_purchases_per_month IS NULL) AS missing_impulse_purchases_per_month,
    SUM(browse_to_buy_ratio IS NULL) AS missing_browse_to_buy_ratio,
    SUM(return_frequency IS NULL) AS missing_return_frequency,
    SUM(budgeting_style IS NULL) AS missing_budgeting_style,
    SUM(brand_loyalty_score IS NULL) AS missing_brand_loyalty_score,
    SUM(impulse_buying_score IS NULL) AS missing_impulse_buying_score,
    SUM(environmental_consciousness IS NULL) AS missing_environmental_consciousness,
    SUM(health_conscious_shopping IS NULL) AS missing_health_conscious_shopping,
    SUM(travel_frequency IS NULL) AS missing_travel_frequency,
    SUM(hobby_count IS NULL) AS missing_hobby_count,
    SUM(social_media_influence_score IS NULL) AS missing_social_media_influence_score,
    SUM(reading_habits IS NULL) AS missing_reading_habits,
    SUM(exercise_frequency IS NULL) AS missing_exercise_frequency,
    SUM(stress_from_financial_decisions IS NULL) AS missing_stress_from_financial_decisions,
    SUM(overall_stress_level IS NULL) AS missing_overall_stress_level,
    SUM(sleep_quality IS NULL) AS missing_sleep_quality,
    SUM(physical_activity_level IS NULL) AS missing_physical_activity_level,
    SUM(mental_health_score IS NULL) AS missing_mental_health_score,
    SUM(daily_session_time_minutes IS NULL) AS missing_daily_session_time_minutes,
    SUM(product_views_per_day IS NULL) AS missing_product_views_per_day,
    SUM(ad_views_per_day IS NULL) AS missing_ad_views_per_day,
    SUM(ad_clicks_per_day IS NULL) AS missing_ad_clicks_per_day,
    SUM(wishlist_items_count IS NULL) AS missing_wishlist_items_count,
    SUM(cart_items_average IS NULL) AS missing_cart_items_average,
    SUM(checkout_abandonments_per_month IS NULL) AS missing_checkout_abandonments_per_month,
    SUM(purchase_conversion_rate IS NULL) AS missing_purchase_conversion_rate,
    SUM(app_usage_frequency IS NULL) AS missing_app_usage_frequency,
    SUM(notification_response_rate IS NULL) AS missing_notification_response_rate,
    SUM(account_age_months IS NULL) AS missing_account_age_months,
    SUM(last_purchase_date IS NULL) AS missing_last_purchase_date,
    SUM(social_sharing_frequency IS NULL) AS missing_social_sharing_frequency,
    SUM(premium_subscription IS NULL) AS missing_premium_subscription,
    SUM(return_rate IS NULL) AS missing_return_rate
FROM projectdata.e_commerce;

-- Query 4: Check blank or space-only values in all text columns checked by Python.
SELECT
    SUM(TRIM(gender) = '') AS blank_gender,
    SUM(TRIM(country) = '') AS blank_country,
    SUM(TRIM(urban_rural) = '') AS blank_urban_rural,
    SUM(TRIM(employment_status) = '') AS blank_employment_status,
    SUM(TRIM(education_level) = '') AS blank_education_level,
    SUM(TRIM(relationship_status) = '') AS blank_relationship_status,
    SUM(TRIM(occupation) = '') AS blank_occupation,
    SUM(TRIM(ethnicity) = '') AS blank_ethnicity,
    SUM(TRIM(language_preference) = '') AS blank_language_preference,
    SUM(TRIM(device_type) = '') AS blank_device_type,
    SUM(TRIM(preferred_payment_method) = '') AS blank_preferred_payment_method,
    SUM(TRIM(product_category_preference) = '') AS blank_product_category_preference,
    SUM(TRIM(shopping_time_of_day) = '') AS blank_shopping_time_of_day,
    SUM(TRIM(budgeting_style) = '') AS blank_budgeting_style,
    SUM(TRIM(last_purchase_date) = '') AS blank_last_purchase_date
FROM projectdata.e_commerce;

-- Query 5: Check age limits and percentage-field ranges.
-- The four rate fields should be between 0 and 100, as in Python.
SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,
    SUM(age < 18 OR age > 80) AS invalid_age_count,
    MIN(cart_abandonment_rate) AS min_abandonment_rate,
    MAX(cart_abandonment_rate) AS max_abandonment_rate,
    SUM(cart_abandonment_rate < 0 OR cart_abandonment_rate > 100) AS invalid_abandonment_count,
    MIN(purchase_conversion_rate) AS min_conversion_rate,
    MAX(purchase_conversion_rate) AS max_conversion_rate,
    SUM(purchase_conversion_rate < 0 OR purchase_conversion_rate > 100) AS invalid_conversion_count,
    MIN(notification_response_rate) AS min_notification_response_rate,
    MAX(notification_response_rate) AS max_notification_response_rate,
    SUM(notification_response_rate < 0 OR notification_response_rate > 100) AS invalid_notification_count,
    MIN(return_rate) AS min_return_rate,
    MAX(return_rate) AS max_return_rate,
    SUM(return_rate < 0 OR return_rate > 100) AS invalid_return_count
FROM projectdata.e_commerce;

-- Query 6: Check that the binary fields contain only 0 or 1.
SELECT
    SUM(has_children NOT IN (0, 1)) AS invalid_has_children,
    SUM(loyalty_program_member NOT IN (0, 1)) AS invalid_loyalty_member,
    SUM(weekend_shopper NOT IN (0, 1)) AS invalid_weekend_shopper,
    SUM(premium_subscription NOT IN (0, 1)) AS invalid_premium_subscription,
    SUM(health_conscious_shopping NOT IN (0, 1)) AS invalid_health_conscious
FROM projectdata.e_commerce;

-- Query 7: Check the recorded purchase-date range and future-dated records.
-- The reference date matches the Python notebook: 30 December 2026.
-- This assumes last_purchase_date was imported as text from the CSV.
SELECT
    MIN(parsed_date) AS earliest_purchase_date,
    MAX(parsed_date) AS latest_purchase_date,
    SUM(parsed_date > '2026-12-30') AS future_dated_records,
    SUM(parsed_date IS NULL) AS unparsed_or_missing_dates
FROM (
    SELECT
        COALESCE(
            STR_TO_DATE(NULLIF(TRIM(last_purchase_date), ''), '%Y-%m-%d'),
            STR_TO_DATE(NULLIF(TRIM(last_purchase_date), ''), '%Y-%m-%d %H:%i:%s'),
            STR_TO_DATE(NULLIF(TRIM(last_purchase_date), ''), '%Y-%m-%dT%H:%i:%s'),
            STR_TO_DATE(NULLIF(TRIM(last_purchase_date), ''), '%d-%m-%Y'),
            STR_TO_DATE(NULLIF(TRIM(last_purchase_date), ''), '%m/%d/%Y')
        ) AS parsed_date
    FROM projectdata.e_commerce
) AS date_check;


-- ================================================================
-- STEP 2: CREATE A CLEAN VIEW
-- ================================================================

-- Query 8: Create a clean view for analysis.
-- Text fields are trimmed and blank text is changed to NULL.
-- Percentage fields remain on the original 0-100 scale to match Python.
-- No rows are deleted and no numeric values are rescaled.
CREATE OR REPLACE VIEW projectdata.v_e_commerce_clean AS
SELECT
    user_id,
    age,
    income_level,
    NULLIF(TRIM(device_type), '') AS device_type,
    monthly_spend,
    cart_abandonment_rate,
    purchase_conversion_rate,
    average_order_value,
    product_views_per_day,
    cart_items_average,
    checkout_abandonments_per_month,
    NULLIF(TRIM(budgeting_style), '') AS budgeting_style,
    NULLIF(TRIM(product_category_preference), '') AS product_category_preference,
    daily_session_time_minutes,
    impulse_buying_score,
    stress_from_financial_decisions,
    overall_stress_level,
    notification_response_rate,
    return_rate,
    last_purchase_date,
    has_children,
    loyalty_program_member,
    weekend_shopper,
    premium_subscription,
    health_conscious_shopping
FROM projectdata.e_commerce;

-- Query 9: Confirm that the clean view contains the same number of rows.
SELECT
    COUNT(*) AS clean_view_rows,
    COUNT(DISTINCT user_id) AS unique_shoppers
FROM projectdata.v_e_commerce_clean;


-- ================================================================
-- STEP 3: OVERALL BUSINESS KPIs
-- ================================================================

-- Query 10: Calculate the same eight overall KPIs as the Python notebook.
-- Rate averages are already percentages; do not multiply them by 100.
SELECT
    COUNT(DISTINCT user_id) AS total_shoppers,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_cart_abandonment_indicator_pct,
    ROUND(AVG(purchase_conversion_rate), 2) AS avg_purchase_conversion_indicator_pct,
    ROUND(AVG(monthly_spend), 2) AS avg_monthly_spend,
    ROUND(AVG(average_order_value), 2) AS avg_order_value,
    ROUND(AVG(product_views_per_day), 2) AS avg_product_views_per_day,
    ROUND(AVG(cart_items_average), 2) AS avg_cart_items,
    ROUND(AVG(checkout_abandonments_per_month), 2) AS avg_checkout_abandonments_per_month
FROM projectdata.v_e_commerce_clean;


-- ================================================================
-- STEP 4: SHOPPER SEGMENT ANALYSIS
-- ================================================================

-- Query 11: Compare abandonment and conversion indicators by age group.
-- The bands match the Python pd.cut() definitions: 18-24 through 65+.
SELECT
    CASE
        WHEN age BETWEEN 18 AND 24 THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        WHEN age BETWEEN 45 AND 54 THEN '45-54'
        WHEN age BETWEEN 55 AND 64 THEN '55-64'
        WHEN age BETWEEN 65 AND 80 THEN '65+'
        ELSE NULL
    END AS age_group,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_abandonment_indicator_pct,
    ROUND(AVG(purchase_conversion_rate), 2) AS avg_conversion_indicator_pct
FROM projectdata.v_e_commerce_clean
GROUP BY age_group
HAVING age_group IS NOT NULL
ORDER BY MIN(age);

-- Query 12: Compare shoppers by income quartile.
-- Cut-offs are taken from the Python notebook's income_level quartiles:
-- 25th percentile = 57,466; 50th percentile = 105,013; 75th percentile = 152,497.
-- These are dataset-relative quartiles, not universal income categories.
SELECT
    CASE
        WHEN income_level <= 57466 THEN 'Q1 - Lowest'
        WHEN income_level <= 105013 THEN 'Q2'
        WHEN income_level <= 152497 THEN 'Q3'
        ELSE 'Q4 - Highest'
    END AS income_group,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_abandonment_indicator_pct,
    ROUND(AVG(purchase_conversion_rate), 2) AS avg_conversion_indicator_pct
FROM projectdata.v_e_commerce_clean
GROUP BY income_group
ORDER BY MIN(income_level);

-- Query 13: Compare abandonment and conversion indicators by budgeting style.
SELECT
    budgeting_style,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_abandonment_indicator_pct,
    ROUND(AVG(purchase_conversion_rate), 2) AS avg_conversion_indicator_pct
FROM projectdata.v_e_commerce_clean
GROUP BY budgeting_style
ORDER BY avg_abandonment_indicator_pct DESC;

-- Query 14: Compare indicators by preferred product category.
-- This is shopper preference, not the category of a verified abandoned cart.
SELECT
    product_category_preference,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_abandonment_indicator_pct,
    ROUND(AVG(purchase_conversion_rate), 2) AS avg_conversion_indicator_pct
FROM projectdata.v_e_commerce_clean
GROUP BY product_category_preference
ORDER BY avg_abandonment_indicator_pct DESC;


-- ================================================================
-- STEP 5: DEVICE COMPARISON
-- ================================================================

-- Query 15: Compare the same device metrics shown in the Python notebook.
-- SQL gives descriptive averages; the Kruskal-Wallis test remains in Python.
SELECT
    device_type,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_abandonment_indicator_pct,
    ROUND(AVG(purchase_conversion_rate), 2) AS avg_conversion_indicator_pct,
    ROUND(AVG(daily_session_time_minutes), 2) AS avg_session_minutes
FROM projectdata.v_e_commerce_clean
GROUP BY device_type
ORDER BY device_type;


-- ================================================================
-- STEP 6: OPTIONAL ADDITIONAL DESCRIPTIVE CHECKS
-- ================================================================

-- Query 16: Compare monthly spend and order value by abandonment-indicator band.
-- The bands use the original 0-100 scale. These are not lost-revenue groups.
SELECT
    CASE
        WHEN cart_abandonment_rate >= 50 THEN 'High (50% or more)'
        WHEN cart_abandonment_rate >= 25 THEN 'Medium (25%-49.99%)'
        WHEN cart_abandonment_rate >= 0 THEN 'Low (below 25%)'
        ELSE 'Unknown'
    END AS abandonment_group,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(monthly_spend), 2) AS avg_monthly_spend,
    ROUND(AVG(average_order_value), 2) AS avg_order_value,
    ROUND(AVG(checkout_abandonments_per_month), 2) AS avg_checkout_abandonments_per_month
FROM projectdata.v_e_commerce_clean
GROUP BY abandonment_group
ORDER BY avg_checkout_abandonments_per_month DESC;

-- Query 17: Explore abandonment by financial-stress and overall-stress scores.
-- This is a descriptive grouping, not a causal or correlation test.
SELECT
    stress_from_financial_decisions,
    overall_stress_level,
    COUNT(DISTINCT user_id) AS shoppers,
    ROUND(AVG(impulse_buying_score), 2) AS avg_impulse_buying_score,
    ROUND(AVG(cart_abandonment_rate), 2) AS avg_abandonment_indicator_pct
FROM projectdata.v_e_commerce_clean
GROUP BY stress_from_financial_decisions, overall_stress_level
ORDER BY avg_abandonment_indicator_pct DESC
LIMIT 30;

-- Query 18: Review the data types if a field name or import type causes an error.
SHOW COLUMNS FROM projectdata.e_commerce;

-- ================================================================
-- END OF SCRIPT
-- ================================================================
