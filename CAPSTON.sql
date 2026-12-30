CREATE TABLE IF NOT EXISTS Salesman (
    Salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    Commision REAL
    );

INSERT INTO Salesman (Salesman_id, name, city, Commision) VALUES
('5001','James Hong','New York',0.15),
('5002','Nail Knite','Paris',0.25),
('5003','Suzuki Ito','Tokyo',0.30),
('5004','Mc Lyon','Berlin',0.25),
('5005','Lausen Hen','Frankfurt',0.40),
('5006','Alberto','Rome',0.14);

SELECT * FROM Salesman;

CREATE TABLE IF NOT EXISTS CUSTOMER (
    CUST_ID INTEGER PRIMARY KEY,
    CUST_NAME TEXT,
    CITY TEXT,
    SALESMAN_ID TEXT
);
INSERT INTO CUSTOMER(CUST_ID, CUST_NAME, CITY, SALESMAN_ID) VALUES
(3002, 'NICK', 'New York', '5002'),
(3003, 'ALEX', 'London', '5002'),
(3004, 'RYAN', 'Paris', '5008'),
(3008, 'BOB', 'Athens', '5005'),
(3005, 'ALBERT', 'Rome', '5006');

SELECT * FROM CUSTOMER;

CREATE TABLE IF NOT EXISTS Orders (
    ord_no TEXT PRIMARY KEY,
    purch_amt REAL,
    ord_date TEXT,
    customer_id INTEGER, 
    Salesman_id TEXT
    );

INSERT INTO Orders(ord_no,purch_amt,ord_date,customer_id,Salesman_id) VALUES
('700001',150.5,'2026-10-10',3001,'5001'),
('700002',151.0,'2026-10-11',3002,'5002'),
('700003',151.5,'2026-10-12',3003,'5003');

SELECT * FROM Orders;

SELECT name,Commision FROM Salesman;


SELECT CUSTOMER.CUST_NAME, Salesman.name,Salesman.city
FROM CUSTOMER
JOIN Salesman ON CUSTOMER.CITY = Salesman.city;

SELECT CUSTOMER.CUST_NAME, Salesman.name,Salesman.city
FROM CUSTOMER
JOIN Salesman ON CUSTOMER.SALESMAN_ID = Salesman.Salesman_id;
SELECT Orders.ord_no, Customer.cust_name,

Orders.customer_id, Orders.Salesman_id

FROM Orders

JOIN Customer

ON Orders.customer_id = CUSTOMER.CUST_ID

JOIN Salesman

ON Orders.Salesman_id = Salesman.Salesman_id

WHERE CUSTOMER.CITY <> Salesman.city;

SELECT Orders.ord_no,Customer.CUST_NAME
FROM Orders 
JOIN CUSTOMER ON Orders.customer_id=CUSTOMER.CUST_ID;