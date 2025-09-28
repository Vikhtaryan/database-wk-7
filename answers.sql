-- Each product for an order is stored in a separate row in orderdetails.
-- This design already satisfies 1NF as per salesDB structure.

-- Example query: Generate a 1NF ProductDetail-style output from salesDB.
SELECT 
    o.orderNumber AS OrderID,
    c.customerName AS CustomerName,
    p.productName AS Product
FROM orders o
JOIN customers c ON o.customerNumber = c.customerNumber
JOIN orderdetails od ON o.orderNumber = od.orderNumber
JOIN products p ON od.productCode = p.productCode
ORDER BY o.orderNumber, p.productName;

-- This ensures each row represents a unique (OrderID, Product) pair and is in 1NF.

QUESTION 2
-- 2NF: Ensure that all non-key attributes are fully functionally dependent on the entire primary key.
-- In salesDB, the orderdetails table has a composite primary key (orderNumber, productCode).
-- The non-key attribute quantityOrdered is fully dependent on both orderNumber and productCode.
--- 1. Orders table associating orders to customers
CREATE TABLE orders_2NF (
    orderNumber INT PRIMARY KEY,
    customerNumber INT,
    orderDate DATE,
    -- other order fields...
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

-- 2. OrderDetails table associating order line items with products
CREATE TABLE orderdetails_2NF (
    orderNumber INT,
    productCode VARCHAR(15),
    quantityOrdered INT,
    -- other orderdetails fields...
    PRIMARY KEY (orderNumber, productCode),
    FOREIGN KEY (orderNumber) REFERENCES orders_2NF(orderNumber),
    FOREIGN KEY (productCode) REFERENCES products(productCode)
);

-- Now, each non-key attribute in orderdetails_2NF depends on the whole (orderNumber, productCode) composite key,
-- and customerName (or customerNumber) is properly factored out, meeting 2NF.

-- Example SELECT across normalized tables to produce flat output as in the question:
SELECT
    od.orderNumber AS OrderID,
    c.customerName AS CustomerName,
    p.productName AS Product,
    od.quantityOrdered AS Quantity
FROM orderdetails od
JOIN orders o ON od.orderNumber = o.orderNumber
JOIN customers c ON o.customerNumber = c.customerNumber
JOIN products p ON od.productCode = p.productCode
ORDER BY od.orderNumber;

-- All non-key columns now depend on the full composite key; there is no partial dependency.
