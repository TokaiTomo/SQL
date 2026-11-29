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

CREATE TABLE IF NOT EXISTS Orders (
    ord_no TEXT PRIMARY KEY,
    purch_amt REAL,
    ord_date TEXT,
    customer_id TEXT,
    Salesman_id TEXT
    );

INSERT INTO Orders(ord_no,purch_amt,ord_date,customer_id,Salesman_id) VALUES
('700001',150.5,'2026-10-10','3001','5001'),
('700002',151.0,'2026-10-11','3002','5002'),
('700003',151.5,'2026-10-12','3003','5003');

SELECT * FROM Orders;

SELECT name,Commision FROM Salesman;