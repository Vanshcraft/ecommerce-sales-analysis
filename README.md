# E-Commerce Sales Analysis

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Vanshcraft/ecommerce-sales-analysis/blob/main/run_analysis.ipynb)

End-to-end analysis of 15,000 e-commerce orders (January 2023 to December 2024): data cleaning in **Python**, business queries in **SQL Server**, and an interactive **Power BI** dashboard.

![E-Commerce Sales Dashboard](images/dashboard.png)

*The state and product charts scroll in Power BI, so the image shows only part of each list.*

## Key metrics

| Total sales | Total profit | Profit margin | Orders | Units sold | Average discount |
|---|---|---|---|---|---|
| ₹4.94 crore | ₹73.8 lakh | 14.94% | 15,000 | 45,191 | 15.01% |

## Business questions

| Question | Answer |
|---|---|
| Which state has the highest sales? | Rajasthan (₹72.3 lakh), then Karnataka and Gujarat |
| Which category is most profitable? | Electronics (₹15.5 lakh profit, 15.16% margin) |
| Which products earn the most revenue? | Tablet (₹22.05 lakh), Smartphone (₹21.48 lakh), Skin Cream (₹20.90 lakh) |
| Which payment mode is used most? | Cash on Delivery (20.39% of orders) |
| What is the monthly trend? | Broadly flat; 2023 and 2024 both total about ₹2.47 crore |

## Recommendations

- Prioritise marketing and stock for Electronics, especially tablets and smartphones.
- Run campaigns to create growth, particularly in February and June.
- Keep all payment options, and encourage prepaid payment to reduce Cash on Delivery costs.
- Review the discount policy: the average discount (15%) is about the same size as the profit margin.

## Project structure

```
├── data/
│   ├── raw/          original dataset (Excel)
│   └── cleaned/      cleaned dataset (CSV)
├── scripts/          Python cleaning script
├── sql/              database setup, import checks, analysis queries
├── dashboard/        Power BI file and PDF export
├── images/           dashboard preview
└── reports/          project summary
```

## How to run

1. **Clean the data**
   ```bash
   pip install -r requirements.txt
   python scripts/clean_data.py
   ```
2. **SQL Server:** run the files in `sql/` in numerical order. First set the CSV path in `02_import_and_validate.sql`.
3. **Dashboard:** open `dashboard/E-Commerce_Dashboard.pbix` in Power BI Desktop.

## Limitations

- Values are very evenly spread across states, categories and payment modes, so differences between them are small.
- Some city names do not match their state (for example, Chennai appears under Uttar Pradesh), so location analysis is at state level only.
