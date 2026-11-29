CREATE TABLE supplier(
    SNO TEXT PRIMARY KEY,
    SNAME TEXT, 
    STATUS INTEGER,
    CITY TEXT
);

INSERT INTO supplier (SNO, SNAME, STATUS, CITY)VALUES
('S1','Smith',20,'London'),
('S2','Bob',30,'Athens'),
('S3','John',20,'Rome'),
('S4', 'Fred',30,'Munich'),
('S5','Albert',20,'Berlin');

SELECT * FROM supplier;
