# Customer Shopping Behaviour Analysis

An end-to-end look at 3,900 shopping customers: who brings in the revenue, whether subscription or discounts change the basket, and which products carry the business.

The current analysis is the notebook, the SQL queries, the charts in `visuals/`, and `powerbi/customer_shopping_dashboard_data.xlsx`.

## Findings

- Total revenue is **$233,081**. The average purchase is **$59.76**.
- Women: 1,248 customers, $75,191 revenue, $60.25 average. Men: 2,652 customers, $157,890 revenue, $59.54 average. Men are 68% of customers and 68% of revenue. The gap is headcount, not spend per person.
- No woman has a subscription or a discount. All **1,053** subscribers are men, and every subscriber has a discount. Another **624** men have a discount and are not subscribed.
- Subscribers spend **$59.49** on average. Customers without a subscription spend **$59.87**. Membership is not lifting the current purchase.
- Average spend also stays near $60 across shipping types, age bands, and past-purchase segments. Express is $60.48 and Standard is $58.46.
- Clothing brings in **$104,264**, about 45% of revenue. Blouse, shirt, and dress lead product revenue, and those totals are close.
- Product ratings only run from **3.63 to 3.86**, so rating is a weak way to rank products. Discount rates by product run from about **33% to 50%**. Hats are discounted most often (50% of 154 customers).
- Past purchases run from 1 to 50. Light (1–15) has 1,179 customers, Regular (16–30) has 1,172, and Frequent (31–50) has 1,549. There is no first-time buyer in this file. Current spend is about $60 in every band.
- Fall has the highest season revenue ($60,018) and the highest average basket ($61.56). Summer is the lowest season at $55,777.

Each row is one customer. `previous_purchases` is a count stored on that row, not a list of past orders.

## Data

`archive/shopping_trends_updated.csv` is the source file.

`archive/shopping_trends.csv` is an earlier copy. Its `Preferred Payment Method` column disagrees with `Payment Method` on 3,283 of 3,900 rows. The analysis uses `Payment Method` from the updated file.

`Promo Code Used` matched `Discount Applied` on every row, so the cleaned file drops it.

Age groups are fixed bands:

- Young Adult: 18–29
- Adult: 30–44
- Middle-aged: 45–59
- Senior: 60–70

`purchase_cadence` merges Fortnightly with Bi-Weekly, and Quarterly with Every 3 Months.

## Project structure

- `notebooks/customer_analysis.ipynb` — cleaning, checks, charts, and the database load
- `cleaned_customer.csv` — cleaned table written by the notebook
- `sql/customer_behavior_queries.sql` — business queries
- `sql/schema.sql` — column layout
- `visuals/` — chart images
- `powerbi/customer_shopping_dashboard_data.xlsx` — tables for a Power BI report
- `Customer-shopping-behaviour.pptx` — slide summary
- `archive/` — source CSV files

The charts in `visuals/` are the current pictures. On Windows, a Power BI report can be built from `powerbi/customer_shopping_dashboard_data.xlsx`.

## How to run

From the project folder:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
jupyter notebook notebooks/customer_analysis.ipynb
```

Run the notebook from the project folder or from `notebooks/`. It finds the CSV either way. Running all cells rewrites `cleaned_customer.csv`, the charts, and the Excel workbook.

The database step is optional. The charts are saved even if PostgreSQL is not running. To load the table:

```bash
createdb customer_behavior
```

The notebook connects as your macOS username to `localhost:5432`, database `customer_behavior`. Copy `.env.example` to `.env` to change the host, port, database, user, or password. Then run `sql/customer_behavior_queries.sql` in that database.

## Technologies

Python, Pandas, Matplotlib, Jupyter, SQL, PostgreSQL, and Power BI.

## Author

Preetika Kour  
Information Science Engineering Student

GitHub: https://github.com/Kourpreetika
