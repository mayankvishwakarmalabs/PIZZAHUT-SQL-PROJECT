# PIZZAHUT-SQL-PROJECT- Data Analysis using SQL

![pizzahut logo](https://github.com/mayankvishwakarmalabs/PIZZAHUT-SQL-PROJECT/blob/main/Pizzahut.jpeg)



## Project Overview

This project analyzes Pizza Hut sales data using SQL to answer 13 business questions about order volume, revenue, pizza popularity, category performance, and sales trends.

### Database Tables

| Table | Description |
| `orders` | Order IDs, dates, and times |
| `orders_details` | Order line items, pizza IDs, and quantities |
| `pizzas` | Pizza sizes, prices, and pizza type IDs |
| `pizza_types` | Pizza names and categories |

### Table Relationships

- `orders.order_id` = `orders_details.order_id`
- `orders_details.pizza_id` = `pizzas.pizza_id`
- `pizzas.pizza_type_id` = `pizza_types.pizza_type_id`

---

## Business Problems and SQL Solutions

### 1. Retrieve the Total Number of Orders

**Objective:** Find the total number of orders placed.

```sql
SELECT
    COUNT(order_id) AS total_orders
FROM
    orders;
```

### 2. Calculate the Total Revenue Generated from Pizza Sales

**Objective:** Calculate total revenue by multiplying the quantity sold by the pizza price.

```sql
SELECT
    ROUND(SUM(orders_details.quantity * pizzas.price), 2) AS total_sales
FROM
    orders_details
JOIN
    pizzas
    ON pizzas.pizza_id = orders_details.pizza_id;
```

### 3. Identify the Highest-Priced Pizza

**Objective:** Find the name and price of the most expensive pizza.

```sql
SELECT
    pizza_types.name,
    pizzas.price
FROM
    pizza_types
JOIN
    pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY
    pizzas.price DESC
LIMIT 1;
```

### 4. Identify the Most Common Pizza Size Ordered

**Objective:** Determine which pizza size appears most frequently in the order details.

```sql
SELECT
    pizzas.size,
    COUNT(orders_details.order_details_id) AS order_count
FROM
    pizzas
JOIN
    orders_details
    ON pizzas.pizza_id = orders_details.pizza_id
GROUP BY
    pizzas.size
ORDER BY
    order_count DESC
LIMIT 1;
```

### 5. List the Top 5 Most-Ordered Pizza Types Along with Their Quantities

**Objective:** Find the five pizza types with the highest total quantity ordered.

```sql
SELECT
    pizza_types.name,
    SUM(orders_details.quantity) AS quantity
FROM
    pizza_types
JOIN
    pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN
    orders_details
    ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY
    pizza_types.name
ORDER BY
    quantity DESC
LIMIT 5;
```

### 6. Find the Total Quantity of Each Pizza Category Ordered

**Objective:** Calculate the total quantity of pizzas ordered in each category.

```sql
SELECT
    pizza_types.category,
    SUM(orders_details.quantity) AS quantity
FROM
    pizza_types
JOIN
    pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN
    orders_details
    ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY
    pizza_types.category
ORDER BY
    quantity DESC;
```

### 7. Determine the Distribution of Orders by Hour of the Day

**Objective:** Analyze the number of orders placed during each hour of the day.

```sql
SELECT
    HOUR(order_time) AS hour,
    COUNT(order_id) AS order_count
FROM
    orders
GROUP BY
    HOUR(order_time);
```

### 8. Find the Category-Wise Distribution of Pizzas

**Objective:** Count the number of pizza types available in each category.

```sql
SELECT
    category,
    COUNT(name)
FROM
    pizza_types
GROUP BY
    category;
```

### 9. Calculate the Average Number of Pizzas Ordered per Day

**Objective:** Calculate the total quantity ordered each day and then find the average daily quantity.

```sql
SELECT
    ROUND(AVG(quantity), 0) AS avg_order_per_day
FROM
    (
        SELECT
            orders.order_date,
            SUM(orders_details.quantity) AS quantity
        FROM
            orders
        JOIN
            orders_details
            ON orders.order_id = orders_details.order_id
        GROUP BY
            orders.order_date
    ) AS order_quantity;
```

### 10. Determine the Top 3 Most-Ordered Pizza Types Based on Revenue

**Objective:** Identify the three pizza types that generate the highest revenue.

```sql
SELECT
    pizza_types.name,
    SUM(orders_details.quantity * pizzas.price) AS revenue
FROM
    pizza_types
JOIN
    pizzas
    ON pizzas.pizza_type_id = pizza_types.pizza_type_id
JOIN
    orders_details
    ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY
    pizza_types.name
ORDER BY
    revenue DESC
LIMIT 3;
```

### 11. Calculate the Percentage Contribution of Each Pizza Category to Total Revenue

**Objective:** Calculate the percentage of total revenue contributed by each pizza category.

```sql
SELECT
    pizza_types.category,
    ROUND(
        (
            SUM(orders_details.quantity * pizzas.price)
            /
            (
                SELECT
                    ROUND(
                        SUM(orders_details.quantity * pizzas.price),
                        2
                    ) AS total_sales
                FROM
                    orders_details
                JOIN
                    pizzas
                    ON pizzas.pizza_id = orders_details.pizza_id
            )
        ) * 100,
        2
    ) AS revenue
FROM
    pizza_types
JOIN
    pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN
    orders_details
    ON orders_details.pizza_id = pizzas.pizza_id
GROUP BY
    pizza_types.category
ORDER BY
    revenue DESC;
```

### 12. Analyze the Cumulative Revenue Generated Over Time

**Objective:** Calculate daily revenue and use a window function to calculate cumulative revenue over time.

```sql
SELECT
    order_date,
    SUM(revenue) OVER (
        ORDER BY order_date
    ) AS cum_revenue
FROM
    (
        SELECT
            orders.order_date,
            SUM(orders_details.quantity * pizzas.price) AS revenue
        FROM
            orders_details
        JOIN
            pizzas
            ON orders_details.pizza_id = pizzas.pizza_id
        JOIN
            orders
            ON orders.order_id = orders_details.order_id
        GROUP BY
            orders.order_date
    ) AS sales;
```

### 13. Determine the Top 3 Most-Ordered Pizza Types Based on Revenue for Each Pizza Category

**Objective:** Rank pizza types by revenue within each category and return the top three pizza types in every category.

```sql
SELECT
    name,
    revenue
FROM
    (
        SELECT
            category,
            name,
            revenue,
            RANK() OVER (
                PARTITION BY category
                ORDER BY revenue DESC
            ) AS rn
        FROM
            (
                SELECT
                    pizza_types.category,
                    pizza_types.name,
                    SUM(orders_details.quantity * pizzas.price) AS revenue
                FROM
                    pizza_types
                JOIN
                    pizzas
                    ON pizzas.pizza_type_id = pizza_types.pizza_type_id
                JOIN
                    orders_details
                    ON orders_details.pizza_id = pizzas.pizza_id
                GROUP BY
                    pizza_types.category,
                    pizza_types.name
            ) AS a
    ) AS b
WHERE
    rn <= 3;
```

**Author:**  Mayank Vishwakarma

