# Customer Shopping Behavior Analysis

**An end-to-end data analytics project using Python, PostgreSQL, and Power BI**

## 1. Project Overview

This project analyzes customer shopping behavior using transactional data from **3,900 purchases** across multiple product categories. The objective is to uncover insights into spending patterns, customer segments, product preferences, discount usage, and subscription behavior to support better business decisions.

The workflow covers data preparation and exploratory data analysis in Python, data cleaning and feature engineering, business-focused SQL analysis in PostgreSQL, and an interactive Power BI dashboard.

## 2. Dataset

The dataset contains **3,900 rows and 18 columns**.

### Key data areas

- **Customer demographics:** age, gender, location, and subscription status.
- **Purchase details:** item purchased, category, purchase amount, season, size, and color.
- **Shopping behavior:** discount applied, promo code used, previous purchases, purchase frequency, review rating, and shipping type.

**Data quality note:** The original dataset contained 37 missing values in the `Review Rating` column. These were imputed using the median review rating for the corresponding product category.

> The project report does not specify the original dataset source or filename. Add those details here if you want to document them.

## 3. Tools & Technologies

| Tool / Technology | How it was used |
|---|---|
| Python | Data loading, exploration, cleaning, and feature engineering |
| pandas | Reading and manipulating the dataset |
| PostgreSQL | Storing the cleaned data and running analytical SQL queries |
| SQL | Answering business questions and comparing customer and product groups |
| Power BI | Building an interactive customer behavior dashboard |

The Python report also uses `df.info()` and `.describe()` for initial inspection and summary statistics. The report does not identify additional Python visualization libraries.

## 4. Project Workflow

### Step 1: Data Loading and Initial Exploration

- Imported the dataset into Python using pandas.
- Inspected the dataset structure and data types with `df.info()`.
- Generated descriptive statistics with `.describe()`.
- Reviewed the available customer, product, purchase, and shopping-behavior fields.

### Step 2: Data Cleaning and Preparation

- Checked for missing values.
- Imputed the 37 missing `Review Rating` values using the median rating within each product category.
- Standardized column names to `snake_case`.
- Created an `age_group` column by grouping customer ages.
- Created a `purchase_frequency_days` feature from purchase data.
- Checked whether `discount_applied` and `promo_code_used` contained redundant information and dropped `promo_code_used`.

### Step 3: PostgreSQL Integration

- Connected the Python workflow to PostgreSQL.
- Loaded the cleaned DataFrame into the database.
- Used PostgreSQL to perform business-focused analysis.

### Step 4: SQL Business Analysis

The SQL analysis addressed the following questions:

1. **Revenue by gender:** Compared total revenue from male and female customers.
2. **High-spending discount users:** Identified customers who used discounts but spent above the average purchase amount.
3. **Top five products by rating:** Ranked products by average review rating.
4. **Shipping type comparison:** Compared average purchase amounts for Standard and Express shipping.
5. **Subscribers vs. non-subscribers:** Compared customer counts, average spend, and total revenue by subscription status.
6. **Discount-dependent products:** Identified five products with the highest percentage of discounted purchases.
7. **Customer segmentation:** Classified customers as New, Returning, or Loyal based on purchase history.
8. **Top products by category:** Listed the top three purchased products within each category.
9. **Repeat buyers and subscriptions:** Examined subscription status among customers with more than five purchases.
10. **Revenue by age group:** Calculated revenue contribution across age groups.

## 5. Key Results

The following figures are taken from the SQL result tables and dashboard shown in the project report.

### Revenue by gender

| Gender | Revenue |
|---|---:|
| Female | 75,191 |
| Male | 157,890 |

### Customer and purchase indicators

| Metric | Result |
|---|---:|
| Customers / records represented | 3,900 |
| Average purchase amount | $59.76 |
| Average review rating | 3.75 |

### Subscribers vs. non-subscribers

| Subscription status | Customers | Average spend | Total revenue |
|---|---:|---:|---:|
| Yes | 1,053 | $59.49 | $62,645 |
| No | 2,847 | $59.87 | $170,436 |

### Average purchase amount by shipping type

| Shipping type | Average purchase amount |
|---|---:|
| Standard | $58.46 |
| Express | $60.48 |

### Top five products by average rating

| Product | Average rating |
|---|---:|
| Gloves | 3.86 |
| Sandals | 3.84 |
| Boots | 3.82 |
| Hat | 3.80 |
| Skirt | 3.78 |

### Products with the highest discount rates

| Product | Discount rate (%) |
|---|---:|
| Hat | 50.00 |
| Sneakers | 49.66 |
| Coat | 49.07 |
| Sweater | 48.17 |
| Pants | 47.37 |

### Customer segments

| Segment | Customers |
|---|---:|
| Loyal | 3,116 |
| Returning | 701 |
| New | 83 |

### Revenue by age group

| Age group | Total revenue |
|---|---:|
| Young Adult | 62,143 |
| Middle-aged | 59,197 |
| Adult | 55,978 |
| Senior | 55,763 |

### Other SQL findings

- The repeat-buyer analysis reported 2,518 repeat buyers among non-subscribers and 958 among subscribers.
- The top-products-by-category analysis identified leading products across Accessories, Clothing, Footwear, and Outerwear. Examples include Jewelry, Blouse, Sandals, and Jacket.

## 6. Power BI Dashboard

An interactive Power BI dashboard was created to present the analysis visually.

The dashboard includes:

- KPI cards for customer count, average purchase amount, and average review rating.
- Subscription-status breakdown.
- Revenue and sales by product category.
- Revenue and sales by age group.
- Filters for subscription status, gender, category, and shipping type.

**Dashboard preview**

Add or replace the image below with the dashboard screenshot from your project repository:

`![Customer Behavior Dashboard](Images/dashboard_preview.png)`

## 7. Business Recommendations

The project report proposes the following actions based on the analysis:

1. **Boost subscriptions:** Promote exclusive benefits to encourage more customers to subscribe.
2. **Build customer loyalty:** Reward repeat buyers and encourage movement into the Loyal segment.
3. **Review discount policy:** Balance the sales benefits of discounts with the need to control margins.
4. **Improve product positioning:** Highlight highly rated and best-selling products in marketing campaigns.
5. **Use targeted marketing:** Focus campaigns on higher-revenue age groups and customers using Express shipping.

## 8. Repository Structure

The following is a suggested structure for organizing the project files. Adjust filenames to match the files in your repository.

```text
customer-shopping-behavior-analysis/
│
├── data/
│   └── customer_shopping_behavior.csv
│
├── python/
│   ├── data_loading.ipynb
│   ├── exploratory_data_analysis.ipynb
│   └── data_cleaning.ipynb
│
├── sql/
│   └── customer_behavior_analysis.sql
│
├── powerbi/
│   └── customer_behavior_dashboard.pbix
│
├── images/
│   └── dashboard_preview.png
│
└── README.md
```

## 9. How to Run the Project

The report documents a Python-to-PostgreSQL workflow and a Power BI dashboard. The steps below provide a practical setup; update filenames and database settings to match your repository.

### Prerequisites

- Python 3
- Jupyter Notebook
- PostgreSQL
- Power BI Desktop

### Step 1: Clone the repository

```bash
git clone <repository-url>
cd customer-shopping-behavior-analysis
```

### Step 2: Install the Python dependencies

```bash
pip install pandas numpy jupyter sqlalchemy psycopg2-binary
```

The packages above are a suggested environment for a pandas/PostgreSQL workflow; adjust them to match the imports in your notebook or script.

### Step 3: Run the Python notebooks

```bash
jupyter notebook
```

Run the notebooks in workflow order:

1. Load and inspect the dataset.
2. Perform exploratory data analysis.
3. Clean the data and create the derived features.

### Step 4: Load the cleaned data into PostgreSQL

Create or select a PostgreSQL database, configure the connection in your Python workflow, and run the data-loading step. Then execute the SQL analysis script against the loaded table.

### Step 5: Open the Power BI dashboard

Open the `.pbix` file in Power BI Desktop. If prompted, update the data source connection to the location of your dataset or database.

## 10. Project Deliverables

- Python-based data loading, exploration, and cleaning workflow.
- Cleaned dataset with standardized column names and engineered features.
- PostgreSQL database table containing the cleaned data.
- SQL business analysis queries and result tables.
- Interactive Power BI customer behavior dashboard.
- Project report documenting the workflow, results, and recommendations.

## 11. Conclusion

This project demonstrates an end-to-end approach to customer shopping behavior analysis. Python was used to prepare and enrich the data, PostgreSQL was used to answer business questions, and Power BI was used to communicate the findings through an interactive dashboard.

The analysis highlights differences in revenue by gender, customer subscription and loyalty patterns, product ratings, discount usage, shipping behavior, and revenue across age groups. These findings provide a basis for more targeted marketing, customer retention, product positioning, and discount strategy.

## 12. Author

**[Your Name]**

- GitHub: [Your GitHub Profile]
- LinkedIn: [Your LinkedIn Profile]
- Email: [Your Email Address]
