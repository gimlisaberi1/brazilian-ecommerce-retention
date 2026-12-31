# Why don't customers come back?

![Power BI customer retention dashboard](dashboard.png)

Customer retention analysis of the [Olist Brazilian e-commerce dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), using PostgreSQL and Power BI.

## Project files

- `olist_retention.pbix` — Power BI report
- `01_views.sql` — PostgreSQL views for orders, items and reviews
- `02_retention_analysis.sql` — retention and review-score analysis
- CSV files — source tables and category translations

## Key findings

- **2.16% of customers returned.** 2,015 of 93,358 bought again on a later day.
- **Late delivery was associated with lower reviews.** Average scores were 2.27 stars for late orders and 4.29 for on-time orders.
- **Late first deliveries were associated with lower retention.** 1.62% returned, compared with 2.20% for on-time deliveries.
- **Lateness alone cannot explain low retention.** About 93% of first orders were on time.
- **Retention varied by first-purchase category.** Fashion bags and accessories (3.94%), furniture and decor (2.91%), and bed, bath and table (2.86%) led categories with 500 or more customers.

## Recommendations

1. Test follow-up offers for first-time buyers in leading categories with a control group.
2. Reduce late deliveries and monitor review scores.
3. Survey on-time customers to understand why they do not return.

## Definitions and quality checks

Customers are identified by `customer_unique_id`. Purchases are delivered orders. A return requires a delivered order on a later calendar day. Late delivery means the delivery date exceeds the estimated date.

Same-day repeat orders are excluded. Tied purchase timestamps are ordered by `order_id`. Orders without delivery dates are excluded from delivery comparisons, and multiple reviews are averaged per order. The original report figures were checked against SQL.

## Reproduce the analysis

1. Extract olist_geolocation_dataset.zip, then import the CSV files into PostgreSQL tables named after their filenames without `.csv`. Use the CSV header as column names and import empty values as NULL. Preserve identifier columns as text and use appropriate numeric and timestamp types.
2. Run `01_views.sql`, followed by `02_retention_analysis.sql`.
3. Open `olist_retention.pbix` in Power BI Desktop. Update the PostgreSQL server and database in Data source settings, then refresh. If your imported view columns differ from the original connection, adjust the Power Query mappings.

The included SQL is a reconstruction of the documented analysis logic. The original SQL files were not present in the supplied folder.

## Limitations

Results are associations. Recent customers had less time to return, and orders containing multiple categories may count in each category.

**Skills** — PostgreSQL, joins, CTEs, window functions, views, Power BI, data modelling and DAX.

