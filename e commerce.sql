-- ALTER TABLE `e-commerce-company-1711263192 (1)` RENAME TO `e_commerce`;

-- select * from e_commerce

-- select * from `3`

-- RENAME TABLE `1` TO orders;
-- select * from customerc
-- ALTER TABLE `e_commerce` RENAME TO `products`;
-- select * from products
-- DESCRIBE customerc;
-- DESCRIBE products;
-- DESCRIBE orders;
-- DESCRIBE orders details;

-- 1
-- top 3 cities
-- ALTER TABLE customerc 
-- CHANGE COLUMN `ï»¿customer_id` `customer_id` INT;



-- SELECT 
--     location,
--     COUNT(customer_id) AS number_of_customers
-- FROM 
--     customerc
-- GROUP BY 
--     location
-- ORDER BY 
--     number_of_customers DESC
-- LIMIT 3;

-- ALTER TABLE orders 
-- CHANGE COLUMN `ï»¿order_id`  `order_id` INT;


-- ALTER TABLE `orders detail`
-- CHANGE COLUMN `ï»¿order_id` `order_id` INT;

-- 2 average purchase quantity per order is 2 but with a high total revenue, suggesting premium product trends.

-- SELECT 
--     product_id AS ProductId,
--     AVG(quantity) AS AvgQuantity,
--     SUM(quantity * price_per_unit) AS TotalRevenue
-- FROM `orders detail`
-- GROUP BY product_id
-- HAVING AVG(quantity) = 2
-- ORDER BY TotalRevenue DESC;

-- 3Use the “Products”, “OrderDetails” and “Orders” table.
-- Return the result table which will help you count the unique number of customers in descending order.

-- SELECT 
--     p.category,
--     COUNT(DISTINCT o.customer_id) AS unique_customers
-- FROM Products p
-- JOIN `orders detail` od ON p.product_id = od.product_id
-- JOIN orders o ON od.order_id = o.order_id
-- GROUP BY p.category
-- ORDER BY unique_customers DESC;

-- 4Analyze the month-on-month percentage change in total sales 
-- WITH MonthlySales AS (
--     SELECT 
--         DATE_FORMAT(order_date, '%Y-%m') AS Month,
--         SUM(total_amount) AS TotalSales
--     FROM Orders
--     GROUP BY DATE_FORMAT(order_date, '%Y-%m')
-- ),
-- SalesWithPrevious AS (
--     SELECT 
--         Month,
--         TotalSales,
--         LAG(TotalSales) OVER (ORDER BY Month) AS PreviousMonthSales
--     FROM MonthlySales
-- )
-- SELECT 
--     Month,
--     TotalSales,
--     ROUND(
--         CASE 
--             WHEN PreviousMonthSales IS NULL OR PreviousMonthSales = 0 THEN NULL
--             ELSE ((TotalSales - PreviousMonthSales) / PreviousMonthSales) * 100
--         END, 2
--     ) AS PercentChange
-- FROM SalesWithPrevious
-- ORDER BY Month;

--  average order value changes month-on-month.
-- WITH MonthlyAvgOrderValue AS (
--     SELECT 
--         DATE_FORMAT(order_date, '%Y-%m') AS Month,
--         ROUND(AVG(total_amount), 2) AS AvgOrderValue
--     FROM Orders
--     GROUP BY DATE_FORMAT(order_date, '%Y-%m')
-- ),
-- WithPreviousMonth AS (
--     SELECT 
--         Month,
--         AvgOrderValue,
--         LAG(AvgOrderValue) OVER (ORDER BY Month) AS PreviousMonthValue
--     FROM MonthlyAvgOrderValue
-- )
-- SELECT 
--     Month,
--     AvgOrderValue,
--     ROUND(AvgOrderValue - PreviousMonthValue, 2) AS ChangeInValue
-- FROM WithPreviousMonth
-- ORDER BY ChangeInValue DESC;

-- 6suggesting high demand and the need for frequent restocking.

-- SELECT 
--     product_id,
--     COUNT(*) AS SalesFrequency
-- FROM `orders detail`
-- GROUP BY product_id
-- ORDER BY SalesFrequency DESC
-- LIMIT 5;

-- 7List products purchased by less than 40% of the customer base, 

-- WITH TotalCustomers AS (
--     SELECT COUNT(DISTINCT customer_id) AS total_customers
--     FROM Customerc
-- ),
-- ProductCustomerStats AS (
--     SELECT 
--         p.product_id,
--         p.name AS product_name,
--         COUNT(DISTINCT o.customer_id) AS unique_customer_count
--     FROM Products p
--     LEFT JOIN `orders detail` od ON p.product_id = od.product_id
--     LEFT JOIN orders o ON od.order_id = o.order_id
--     GROUP BY p.product_id, p.name
-- )
-- SELECT 
--     pcs.product_id,
--     pcs.product_name AS Name,
--     pcs.unique_customer_count AS UniqueCustomerCount
-- FROM ProductCustomerStats pcs
-- CROSS JOIN TotalCustomers tc
-- WHERE (pcs.unique_customer_count * 100.0 / tc.total_customers) < 40
--    OR pcs.unique_customer_count IS NULL
-- ORDER BY pcs.unique_customer_count;

-- poor visibility on platform

-- 8Evaluate the month-on-month growth rate in the customer base to understand the effectiveness of marketing campaigns

-- WITH FirstPurchasePerCustomer AS (
--     SELECT 
--         customer_id,
--         DATE_FORMAT(MIN(order_date), '%Y-%m') AS FirstPurchaseMonth
--     FROM orders
--     GROUP BY customer_id
-- )
-- SELECT 
--     FirstPurchaseMonth,
--     COUNT(customer_id) AS TotalNewCustomers
-- FROM FirstPurchasePerCustomer
-- GROUP BY FirstPurchaseMonth
-- ORDER BY FirstPurchaseMonth ASC;

-- downward trend marketpurchase is not effective

-- 9Identify the months with the highest sales volume, aiding in planning for stock levels, marketing efforts, and staffing
-- SELECT 
--     DATE_FORMAT(order_date, '%Y-%m') AS Month,
--     SUM(total_amount) AS TotalSales
-- FROM Orders
-- GROUP BY DATE_FORMAT(order_date, '%Y-%m')
-- ORDER BY TotalSales DESC
-- LIMIT 3;

-- in septmber & december product restocking increased

-- SELECT 
--     od.product_id,
--     p.name AS ProductName,
--     SUM(od.quantity) AS TotalUnitsSold,
--     COUNT(*) AS OrderFrequency
-- FROM `orders detail` od
-- JOIN products p ON od.product_id = p.product_id
-- GROUP BY od.product_id, p.name
-- ORDER BY TotalUnitsSold DESC
-- LIMIT 5;

-- highest selling product is digital slr camera

-- SELECT 
--     p.category,
--     COUNT(DISTINCT o.customer_id) AS UniqueCustomers
-- FROM Products p
-- JOIN `orders detail` od ON p.product_id = od.product_id
-- JOIN orders o ON od.order_id = o.order_id
-- GROUP BY p.category
-- ORDER BY UniqueCustomers DESC;

-- electronic category attract widest audience

-- SELECT 
--     DATE_FORMAT(order_date, '%Y-%m') AS Month,
--     COUNT(*) AS OrderCount,
--     SUM(total_amount) AS TotalRevenue,
--     AVG(total_amount) AS AvgOrderValue,
--     max(total_amount) AS MaxOrderValue,
--     MIN(total_amount) AS MinOrderValue
-- FROM orders
-- GROUP BY DATE_FORMAT(order_date, '%Y-%m')
-- ORDER BY TotalRevenue DESC
-- LIMIT 5;

-- in 2023-09 sept demand is peak





