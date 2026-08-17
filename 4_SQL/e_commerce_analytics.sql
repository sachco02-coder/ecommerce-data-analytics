CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

#PART 1 — DATABASE VALIDATION
#Q1. How many records are in the table?
SELECT COUNT(*) AS total_rows
FROM ecommerce_sales;

#Q2. How many unique orders are there?
SELECT COUNT(DISTINCT Order_ID) AS total_orders
FROM ecommerce_sales;

#Q3. How many unique customers are there?
SELECT COUNT(DISTINCT Customer_ID) AS total_customers
FROM ecommerce_sales;

#Q4. What are the minimum and maximum order dates?
SELECT
    MIN(Order_Date) AS first_order_date,
    MAX(Order_Date) AS last_order_date
FROM ecommerce_sales;

#Q5. Are there NULL values in important columns?
SELECT
    SUM(Order_ID IS NULL) AS missing_order_id,
    SUM(Customer_ID IS NULL) AS missing_customer_id,
    SUM(Product_ID IS NULL) AS missing_product_id,
    SUM(Sales IS NULL) AS missing_sales,
    SUM(Profit IS NULL) AS missing_profit
FROM ecommerce_sales;

#PART 2 — BASIC SQL
#Q6. Display the first 10 orders.
SELECT *
FROM ecommerce_sales
LIMIT 10;

#Q7. Show all unique categories.
SELECT DISTINCT Category
FROM ecommerce_sales;

#Q8. Show all unique regions.
SELECT DISTINCT Region
FROM ecommerce_sales;

#Q9. Find orders where Sales > 1000.
SELECT
    Order_ID,
    Customer_Name,
    Product_Name,
    Sales
FROM ecommerce_sales
WHERE Sales > 1000
ORDER BY Sales DESC;

#Q10. Find products with negative profit.
SELECT
    Product_Name,
    Sales,
    Profit
FROM ecommerce_sales
WHERE Profit < 0
ORDER BY Profit;

#Q11. Find orders with discount greater than 20%.
SELECT
    Order_ID,
    Product_Name,
    Discount,
    Sales,
    Profit
FROM ecommerce_sales
WHERE Discount > 0.20
ORDER BY Discount DESC;
#Q12. Show the 10 highest-sales orders.
SELECT
    Order_ID,
    Customer_Name,
    Product_Name,
    Sales
FROM ecommerce_sales
ORDER BY Sales DESC
LIMIT 10;

#Q13. Show the 10 most profitable orders.
SELECT
    Order_ID,
    Customer_Name,
    Product_Name,
    Profit
FROM ecommerce_sales
ORDER BY Profit DESC
LIMIT 10;

#Q14. Find orders from the Consumer segment.
SELECT *
FROM ecommerce_sales
WHERE Segment = 'Consumer';

#Q15. Find orders from a particular region.
SELECT *
FROM ecommerce_sales
WHERE Region = 'West';

#Part 3 BUSINESS ANALYSIS
#Q16. What are total sales?
SELECT
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales;

#Q17. What is total profit?
SELECT
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales;

#Q18. What is the average order value?
SELECT
    SUM(Sales) / COUNT(DISTINCT Order_ID) AS Average_Order_Value
FROM ecommerce_sales;

#Q19. What is the overall profit margin?
SELECT
    SUM(Profit) / SUM(Sales) * 100 AS Profit_Margin
FROM ecommerce_sales;

#Q20. What are sales by category?
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Sales DESC;

#Q21. What is profit by category?
SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Profit DESC;

#Q22. Which region generates the most sales?
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Region
ORDER BY Total_Sales DESC;

#Q23. Which region generates the most profit?
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Region
ORDER BY Total_Profit DESC;

#Q24. What are sales by customer segment?
SELECT
    Segment,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

#Q25. What are profit and sales by segment?
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Profit) / SUM(Sales) * 100 AS Profit_Margin
FROM ecommerce_sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

#Q26. Classify orders based on sales.
SELECT
    Order_ID,
    Sales,
    CASE
        WHEN Sales >= 1000 THEN 'High Value'
        WHEN Sales >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Value_Category
FROM ecommerce_sales;

#Q27. Classify products based on profit.
SELECT
    Product_Name,
    Profit,
    CASE
        WHEN Profit > 0 THEN 'Profitable'
        WHEN Profit < 0 THEN 'Loss'
        ELSE 'Break Even'
    END AS Profit_Status
FROM ecommerce_sales;

#Q28. Find products whose sales are above average.
SELECT
    Product_Name,
    Sales
FROM ecommerce_sales
WHERE Sales > (
    SELECT AVG(Sales)
    FROM ecommerce_sales
)
ORDER BY Sales DESC;

#Q29. Find orders with profit above average.
SELECT
    Order_ID,
    Product_Name,
    Profit
FROM ecommerce_sales
WHERE Profit > (
    SELECT AVG(Profit)
    FROM ecommerce_sales
)
ORDER BY Profit DESC;

#Q30. Find the highest-selling product.
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 1;

#Q31. Find the most profitable product.
SELECT
    Product_Name,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 1;

#Q32. Find products that generated losses overall.
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

#Q33. Create a customer summary table.
CREATE TABLE customer_summary AS
SELECT
    Customer_ID,
    Customer_Name,
    Segment,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY
    Customer_ID,
    Customer_Name,
    Segment;

SELECT *
FROM customer_summary
LIMIT 10;

#Q34. Join customer summary with order data.
SELECT
    e.Order_ID,
    e.Customer_ID,
    e.Product_Name,
    e.Sales,
    c.Total_Orders,
    c.Total_Sales AS Customer_Total_Sales
FROM ecommerce_sales e
JOIN customer_summary c
    ON e.Customer_ID = c.Customer_ID
LIMIT 20;

#Q35. Find your top 10 customers.
SELECT
    Customer_ID,
    Customer_Name,
    Total_Orders,
    Total_Sales,
    Total_Profit
FROM customer_summary
ORDER BY Total_Sales DESC
LIMIT 10;

#Q36. Find customers with more than 5 orders.
SELECT
    Customer_ID,
    Customer_Name,
    Total_Orders,
    Total_Sales
FROM customer_summary
WHERE Total_Orders > 5
ORDER BY Total_Orders DESC;

#Q37. Calculate category performance using a CTE.
WITH category_summary AS (
    SELECT
        Category,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit
    FROM ecommerce_sales
    GROUP BY Category
)
SELECT
    Category,
    Total_Sales,
    Total_Profit,
    Total_Profit / Total_Sales * 100 AS Profit_Margin
FROM category_summary
ORDER BY Total_Sales DESC;

#Q38. Find high-sales, low-profit categories.
WITH category_summary AS (
    SELECT
        Category,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit
    FROM ecommerce_sales
    GROUP BY Category
)
SELECT
    Category,
    Total_Sales,
    Total_Profit
FROM category_summary
WHERE Total_Sales > (
    SELECT AVG(Total_Sales)
    FROM category_summary
)
AND Total_Profit < (
    SELECT AVG(Total_Profit)
    FROM category_summary
);

#Q39. Find customers whose spending is above average.
WITH customer_sales AS (
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales
    FROM ecommerce_sales
    GROUP BY Customer_ID, Customer_Name
)
SELECT *
FROM customer_sales
WHERE Total_Sales > (
    SELECT AVG(Total_Sales)
    FROM customer_sales
)
ORDER BY Total_Sales DESC;

#Q40. Find the best-performing region.
WITH region_summary AS (
    SELECT
        Region,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit
    FROM ecommerce_sales
    GROUP BY Region
)
SELECT *
FROM region_summary
ORDER BY Total_Profit DESC
LIMIT 1;

#Q41. Rank products by sales.
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Sales_Rank
FROM ecommerce_sales
GROUP BY Product_Name;

#Q42. Rank customers by total sales.
SELECT
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS Total_Sales,
    RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Customer_Rank
FROM ecommerce_sales
GROUP BY Customer_ID, Customer_Name;

#Q43. Top 10 customers using RANK.
WITH customer_rank AS (
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales,
        RANK() OVER (
            ORDER BY SUM(Sales) DESC
        ) AS Sales_Rank
    FROM ecommerce_sales
    GROUP BY Customer_ID, Customer_Name
)
SELECT *
FROM customer_rank
WHERE Sales_Rank <= 10;

#Q44. Rank products within each category.
WITH product_sales AS (
    SELECT
        Category,
        Product_Name,
        SUM(Sales) AS Total_Sales
    FROM ecommerce_sales
    GROUP BY Category, Product_Name
)
SELECT
    Category,
    Product_Name,
    Total_Sales,
    RANK() OVER (
        PARTITION BY Category
        ORDER BY Total_Sales DESC
    ) AS Category_Rank
FROM product_sales;

#Q45. Find the top 3 products in every category.
WITH product_sales AS (
    SELECT
        Category,
        Product_Name,
        SUM(Sales) AS Total_Sales
    FROM ecommerce_sales
    GROUP BY Category, Product_Name
),
ranked_products AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY Category
            ORDER BY Total_Sales DESC
        ) AS Product_Rank
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE Product_Rank <= 3;

#Q46. Calculate running sales total by month.
WITH monthly_sales AS (
    SELECT
        'Year_Month',
        SUM(Sales) AS Total_Sales
    FROM ecommerce_sales
    GROUP BY 'Year_Month'
)
SELECT
    'Year_Month',
    Total_Sales,
    SUM(Total_Sales) OVER (
        ORDER BY 'Year_Month'
    ) AS Running_Sales
FROM monthly_sales
ORDER BY 'Year_Month';

#Q47. Calculate month-over-month sales.
WITH monthly_sales AS (
    SELECT
        'Year_Month',
        SUM(Sales) AS Total_Sales
    FROM ecommerce_sales
    GROUP BY 'Year_Month'
),
sales_with_previous AS (
    SELECT
        'Year_Month',
        Total_Sales,
        LAG(Total_Sales) OVER (
            ORDER BY 'Year_Month'
        ) AS Previous_Month_Sales
    FROM monthly_sales
)
SELECT
    'Year_Month',
    Total_Sales,
    Previous_Month_Sales,
    Total_Sales - Previous_Month_Sales AS Sales_Change,
    (Total_Sales - Previous_Month_Sales)
        / NULLIF(Previous_Month_Sales, 0) * 100
        AS Growth_Percentage
FROM sales_with_previous
ORDER BY 'Year_Month';

#Q48. Which products have high sales but low profit margin?
WITH product_summary AS (
    SELECT
        Product_Name,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100
            AS Profit_Margin
    FROM ecommerce_sales
    GROUP BY Product_Name
)
SELECT *
FROM product_summary
WHERE Total_Sales > (
    SELECT AVG(Total_Sales)
    FROM product_summary
)
AND Profit_Margin < (
    SELECT AVG(Profit_Margin)
    FROM product_summary
)
ORDER BY Total_Sales DESC;
#Q49. Which customer segment has the highest profit margin?
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Profit) / NULLIF(SUM(Sales), 0) * 100
        AS Profit_Margin
FROM ecommerce_sales
GROUP BY Segment
ORDER BY Profit_Margin DESC
LIMIT 1;

#Q50. Create a management-level KPI summary.
SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID),
        2
    ) AS Average_Order_Value,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin
FROM ecommerce_sales;