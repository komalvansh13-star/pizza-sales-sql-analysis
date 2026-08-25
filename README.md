# pizza-sales-sql-analysis
Pizza Sales Analysis (SQL)
What this project is

SQL analysis of a pizza restaurant's sales data using MySQL. The project moves from basic aggregate queries to more advanced multi-table joins, subqueries, and window functions to answer real business questions about revenue, order patterns, and product performance.

Dataset / Tables used
orders — order ID, order date, order time
orders_details — order ID, pizza ID, quantity ordered
pizzas — pizza ID, pizza type ID, size, price
pizza_types — pizza type ID, name, category (e.g. Classic, Veggie, Supreme, Chicken)
Business questions answered
What is the total number of orders placed?
What is the total revenue generated from pizza sales?
Which is the highest-priced pizza?
What is the most commonly ordered pizza size?
What are the top 5 most ordered pizza types by quantity?
What is the total quantity ordered per pizza category?
How are orders distributed across hours of the day?
What is the average number of pizzas ordered per day?
Which are the top 3 pizza types by revenue?
What percentage of total revenue does each pizza type contribute?
How does cumulative revenue trend over time?
SQL concepts used
Aggregate functions (COUNT, SUM, AVG)
Multi-table JOINs across a 4-table relational schema
GROUP BY and ORDER BY for ranked/grouped insights
Subqueries (nested SELECT for average daily orders and revenue percentage)
Window functions (SUM() OVER (ORDER BY ...)) for cumulative revenue analysis
Tools

MySQL
