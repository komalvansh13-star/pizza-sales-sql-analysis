use pizzahut;

-- Retrieve the total number of orders placed.
SELECT COUNT(order_id) AS total_orders FROM orders;

-- Calculate the total revenue generated from pizza sales.
SELECT 
SUM( orders_details.quantity * pizzas.price) AS total_sales
FROM orders_details JOIN pizzas
ON orders_details.pizza_id = pizzas.pizza_id;

-- Identify the highest-priced pizza.
SELECT  pizza_types.name, pizzas.price
FROM pizza_types JOIN pizzas 
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT  1;

-- Identify the most common pizza size ordered.
SELECT pizzas.size, count(orders_details.order_detail_id) AS size_count
FROM pizzas JOIN orders_details
ON pizzas.pizza_id = orders_details.pizza_id
GROUP BY pizzas.size;


-- List the top 5 most ordered pizza types along with their quantities.pizza_types
SELECT pizza_types.name,
SUM(orders_details.quantity) AS quantity
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN orders_details
ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY quantity DESC
LIMIT 5;

use pizzahut;
-- Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT pizza_types.category,
SUM(orders_details.quantity) AS quantity
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN orders_details
ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;


-- Determine the distribution of orders by hour of the day.
select hour(order_time), 
count(order_id) 
from orders 
group by hour(order_time);


-- Group the orders by date and calculate the average number of pizzas ordered per day.
select avg(quantity) from 
(select orders.order_date,sum(orders_details.quantity) as quantity
from orders join orders_details
on orders.order_id = orders_details.order_id
group by orders.order_date) as date ;

-- Determine the top 3 most ordered pizza types based on revenue.
select pizza_types.name, 
SUM(orders_details.quantity * pizzas.price) AS revenue
from pizza_types join pizzas 
on pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN orders_details
ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3 ;


-- Calculate the percentage contribution of each pizza type to total revenue.
select pizza_types.name, 
(SUM(orders_details.quantity * pizzas.price)*100 / 
(select sum(orders_details.quantity * pizzas.price)
from orders_details join pizzas 
on orders_details.pizza_id = pizzas.pizza_id)) as revenue 
from pizza_types join pizzas 
on pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN orders_details
ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC;


-- Analyze the cumulative revenue generated over time.
select order_date, daily_revenue,
sum(daily_revenue) over(order by order_date) as cum_revenue
from
(select orders.order_date,
sum(orders_details.quantity*pizzas.price) as daily_revenue
from pizzas join orders_details
on pizzas.pizza_id = orders_details.pizza_id
join orders
on orders_details.order_id = orders.order_id
group by orders.order_date) as sales;




