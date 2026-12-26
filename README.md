# zepto-inventory-sql-analysis
A MySQL portfolio project that explores a Zepto inventory dataset, checks data quality, normalizes price values, and answers business questions about discounts, stock availability, category value, and package weights.

**Author:** [Megha Thakur](https://github.com/thakurmegha05)  
**Database:** MySQL Server 8.0.46
**Tools:** MySQL Workbench 8.0.47

## Project objectives

- Inspect the structure and completeness of an inventory dataset.
- Identify missing values and zero-price records for review.
- Convert source price values from paise to rupees.
- Use aggregation, filtering, sorting, and `CASE` expressions to answer inventory questions.

## Dataset

The dataset was downloaded from the [Zepto Inventory Dataset on Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset). The CSV is
included in this repository.

## Analysis included

The SQL script covers:

1. Record count and sample preview
2. Missing-value checks
3. Product category listing
4. In-stock and out-of-stock counts
5. Repeated product names across SKUs
6. Zero-price records for review
7. Highest discount percentages
8. Out-of-stock products ordered by MRP
9. Estimated available inventory value by category
10. Products above a price threshold with low discounts
11. Average discount by category
12. Price per gram and weight-based product classification
13. Minimum and maximum package weights
14. Total available inventory weight by category

## Run the project

1. Install MySQL 8.x and open MySQL Workbench.
2. Download the CSV from the Kaggle source linked above.
3. Open `sql/zepto_project.sql` and run the database and table creation statements.
4. Import the CSV into the `zepto` table. Do not map the CSV to `sku_id`.
5. Confirm that the imported row count matches the CSV before interpreting results.
6. The source prices are in paise. Uncomment and run the conversion block in the SQL file once after each fresh import. Do not run it again on already-converted data.
7. Run the validation and analysis queries. Review zero values and missing values before drawing conclusions.

## Important interpretation notes

- `outOfStock` uses `0` for in stock and `1` for out of stock.
- The category inventory value query multiplies available units by discounted selling price. It estimates the value of listed available inventory; it does not represent completed sales or actual revenue.
- Price-per-gram results are ordered ascending so lower-cost products appear first.
- Repeated product names may refer to different package sizes or SKUs and are not automatically data errors.
- The SQL conversion block changes the table data. Run it only once after importing the original paise-denominated CSV.

## Screenshots

Screenshots are included as examples of the Workbench queries and result grids. performed data analysis on 1831 data from the csv file.

## Skills demonstrated

MySQL table design, CSV import, data-quality checks, numeric data normalization, aggregation, grouping, filtering, conditional logic, and business-oriented analysis.
