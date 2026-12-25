# Online Food Delivery Platform

**Course:** CMPE343 - Database Management Systems and Programming I
**University:** Cyprus International University
**Term:** Fall 2026-2027

## Project Description

This project is a relational database for an online food delivery platform. Customers choose a restaurant, order menu items, pay for the order, and receive it from a delivery driver. The database stores customers, restaurants, menu items, orders, order lines, payments and deliveries. It was designed in PostgreSQL and implemented on the cloud platform Supabase. We also wrote SQL queries that give useful information to management, such as revenue, popular restaurants and late deliveries.

## Project Members and Contributions

| Member | Name | Student Number | Responsibilities |
| --- | --- | --- | --- |
| Member 1 | Derick Matsenguane | 22302538 | Designed the database architecture, ER diagram and relational model. Defined primary keys, foreign keys, constraints and default values, and wrote the DDL script (01_schema.sql), and SQL Queries Q1–Q3. |
| Member 2 | Oni Olorunfemi Emmanuel | 22210730 | Created the sample data and wrote the INSERT, UPDATE and DELETE statements (02_data.sql). Checked that the data respects all foreign keys, and SQL Queries Q4-Q6. |
| Member 3 | Marvelous Macuacua | 22327422 | SQL Queries Q7–Q9, AWrote the complex queries with joins, subqueries, GROUP BY, HAVING and aggregate functions. |
| Member 4 | Aminuddin Muhamad | 22416319 | SQL Queries Q10–Q12, Wrote the queries with character, date, numeric and advanced functions. Tested and validated all queries and constraints in Supabase. |
| Member 5 | Kailanny Fauzia | 22328041 | SQL Queries Q13–Q15, Wrote the introduction and assumptions, the README.md and the report structure. Organised the screenshots and wrote three basic queries. |

## Objectives

- Design a database with at least 7 related tables.
- Use primary keys, foreign keys, constraints and default values.
- Fill the database with sample data and practise INSERT, UPDATE and DELETE.
- Write at least 15 SQL queries using joins, subqueries, GROUP BY, ORDER BY, aggregate functions, and character, date, numeric and advanced functions.
- Publish all work on GitHub and write a project report.

## Technologies Used

| Tool | Purpose |
| --- | --- |
| PostgreSQL | Relational database system |
| Supabase | Cloud platform that hosts the database (SQL Editor and Table Editor) |
| GitHub | Stores and shares the project files |
| Graphviz | Used to draw the ER diagram image |

## Database Structure

| Table | Purpose | Primary key |
| --- | --- | --- |
| `customers` | People who order food | `customer_id` |
| `restaurants` | Restaurants on the platform | `restaurant_id` |
| `menu_items` | Dishes offered by each restaurant | `item_id` |
| `orders` | One order placed by a customer at a restaurant | `order_id` |
| `order_items` | The dishes inside an order (with quantity and the price at order time) | `order_item_id` |
| `payments` | The payment of an order (one payment per order) | `payment_id` |
| `deliveries` | The delivery of an order (one delivery per order) | `delivery_id` |

### Relationships

| Parent | Child | Type | Foreign key |
| --- | --- | --- | --- |
| customers | orders | one to many | `orders.customer_id` |
| restaurants | orders | one to many | `orders.restaurant_id` |
| restaurants | menu_items | one to many | `menu_items.restaurant_id` |
| orders | order_items | one to many | `order_items.order_id` |
| menu_items | order_items | one to many | `order_items.item_id` |
| orders | payments | one to one (optional) | `payments.order_id` (UNIQUE) |
| orders | deliveries | one to one (optional) | `deliveries.order_id` (UNIQUE) |

### Design decisions

- `order_items.unit_price` stores the price at the time of the order, so later menu price changes do not change old orders.
- There is no `total_amount` column in `orders`. The total is calculated as `SUM(quantity * unit_price)`, so the data cannot become inconsistent.
- Assumption: the items of an order belong to the restaurant of that order. The sample data follows this rule.
- Delivery drivers are stored as a name in `deliveries` to keep the design simple.

### ER Diagram

| File | Content |
| --- | --- |
| `diagrams/er_diagram,png` | Entity Relationship Diagram (ERD): visual representation of the 7 database tables, their attributes, primary keys, foreign keys and relationships |

## SQL Scripts

| File | Content |
| --- | --- |
| `database/01_schema.sql` | DDL: creates the 7 tables with keys, constraints and default values |
| `database/02_data.sql` | DML: sample data (INSERT), UPDATE and DELETE demonstrations, row-count check |
| `database/03_queries.sql` | The 15 SQL queries |

## The 15 Queries

| No. | Title | Main SQL concepts |
| --- | --- | --- |
| Q1 | Menu catalogue of Kyrenia restaurants | INNER JOIN, WHERE, ORDER BY |
| Q2 | Latest 10 orders with customer and restaurant | multi-table JOIN, LIMIT |
| Q3 | Number of menu items per restaurant | LEFT JOIN, COUNT, GROUP BY |
| Q4 | Orders by status | COUNT, GROUP BY |
| Q5 | Available items priced above 10 | WHERE, ORDER BY |
| Q6 | Orders placed in November 2026 | date range filter |
| Q7 | Restaurant revenue ranking | JOIN, SUM, COUNT, GROUP BY, HAVING |
| Q8 | Customers who never ordered | subquery with NOT IN |
| Q9 | Orders above the average order value | subquery with AVG, JOIN |
| Q10 | Monthly revenue and average order value | GROUP BY, TO_CHAR, SUM, ROUND |
| Q11 | Delayed deliveries | EXTRACT, ROUND, CASE |
| Q12 | Customer profile formatting | UPPER, LENGTH, LEFT, CONCAT, TO_CHAR |
| Q13 | Customers living in Kyrenia | WHERE, ORDER BY |
| Q14 | Five most expensive menu items | ORDER BY, LIMIT |
| Q15 | Payment summary by method | COUNT, SUM, AVG, MIN, MAX |

## Screenshots

Screenshots of the real results from Supabase are stored in:

- `screenshots/tables/` - the rows of each table
- `screenshots/dml/` - INSERT, UPDATE and DELETE steps
- `screenshots/queries/` - the result of each query (Q01 to Q15)

## Project Structure

```
online-food-delivery-platform/
├── README.md
├── database/
│   ├── 01_schema.sql
│   ├── 02_data.sql
│   └── 03_queries.sql
├── diagrams/
│   └── er_diagram.png
├── screenshots/
│   ├── tables/
│   ├── dml/
│   └── queries/
├── report/
│   ├── Online_Food_Delivery_Report.pdf
│   └── Online_Food_Delivery_Report.docx
├── presentation/
│   └── Online Food Delivery Presentation.pptx
```
