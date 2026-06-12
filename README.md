# DMart Customer Database — MySQL

A beginner level MySQL project that manages customers, products, and orders for a store called DMart.

---

## Tables

- **customers** — stores customer name, email, phone, and city
- **products** — stores product name, category, price, and stock
- **orders** — links customers to products with quantity and date

---

## How to Run

```bash
mysql -u root -p < create_database.sql
mysql -u root -p dmart < create_tables.sql
mysql -u root -p dmart < insert_data.sql
mysql -u root -p dmart < queries.sql
```

---

## What the Queries Cover

- SELECT, WHERE, and ORDER BY
- JOIN across three tables
- GROUP BY with COUNT and SUM
- UPDATE to change stock
- DELETE example (commented out for safety)

---

## Files

| File | What it does |
|------|--------------|
| `create_database.sql` | Creates the dmart database |
| `create_tables.sql` | Creates customers, products, and orders tables |
| `insert_data.sql` | Adds sample customers, products, and orders |
| `queries.sql` | All SELECT, JOIN, GROUP BY, UPDATE queries |
