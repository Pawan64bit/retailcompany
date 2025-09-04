Create Database RetailCompany;
Use RetailCompany;

Create table Products (product_id int Primary Key, product_name VARCHAR(50), category_id int, supplier_id int, price decimal, 
foreign key(category_id) references Categories(category_id),
foreign key(supplier_id) references Suppliers(supplier_id));

Create table Categories ( category_id int Primary Key, category_name VARCHAR(50));

Create table Suppliers ( supplier_id int Primary Key, supplier_name VARCHAR(50), contact_email VARCHAR(50));

Create table Inventory ( inventory_id int Primary Key, product_id int, quantity int, last_updated date,
foreign key(product_id) references Products(product_id));

Create table Orders ( order_id int Primary Key, product_id int, order_date DATE, quantity_ordered int, total_price DECIMAL,
foreign key(product_id) references Products(product_id));



SELECT P.product_name, C.category_name FROM Products AS P
INNER JOIN Categories AS C ON P.category_id = C.category_id;

SELECT P.product_name, S.supplier_name FROM Products AS P
LEFT JOIN Suppliers AS S ON P.supplier_id = S.supplier_id;

SELECT S.supplier_name, P.product_name FROM Products AS P
RIGHT JOIN Suppliers AS S ON P.supplier_id = S.supplier_id;

SELECT P.product_name, S.supplier_name FROM Products AS P
LEFT JOIN Suppliers AS S ON P.supplier_id = S.supplier_id
UNION
SELECT S.supplier_name, P.product_name FROM Suppliers AS S
RIGHT JOIN Products AS P ON P.supplier_id = S.supplier_id
WHERE P.product_id IS NULL;

SELECT P.product_name, S.supplier_name, I.quantity FROM Products AS P
INNER JOIN Suppliers AS S ON P.supplier_id = S.supplier_id
INNER JOIN Inventory AS I ON P.product_id = I.product_id
WHERE I.quantity > 0;

SELECT P.product_name, SUM(O.quantity_ordered) AS total_quantity_ordered, SUM(O.total_price) AS total_revenue
FROM Orders AS O
INNER JOIN Products AS P ON O.product_id = P.product_id
GROUP BY P.product_name
ORDER BY total_revenue DESC;

SELECT O.order_id, O.order_date, P.product_name, C.category_name, S.supplier_name, O.quantity_ordered, O.total_price
FROM Orders AS O
INNER JOIN Products AS P ON P.product_id = O.product_id
INNER JOIN Categories AS C ON P.category_id = C.category_id
INNER JOIN Suppliers AS S ON P.supplier_id = S.supplier_id;

SELECT P.product_name, S.supplier_name, I.quantity FROM Products AS P
INNER JOIN Inventory AS I ON P.product_id = I.product_id
INNER JOIN Suppliers AS S ON P.supplier_id = S.supplier_id
WHERE I.quantity < 10;




SELECT S.supplier_name FROM Suppliers AS S
INNER JOIN Products AS P ON P.supplier_id = S.supplier_id
GROUP BY S.supplier_id
HAVING COUNT(DISTINCT P.category_id) > 1;

SELECT P.product_name FROM Products AS P
LEFT JOIN Orders AS O ON P.product_id = O.product_id
WHERE O.product_id IS NULL;

SELECT C.category_name FROM Products AS P
INNER JOIN Categories AS C ON P.category_id = C.category_id
INNER JOIN Orders AS O ON P.product_id = O.product_id
GROUP BY C.category_name
ORDER BY SUM(O.total_price) DESC LIMIT 1;

