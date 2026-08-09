

INSERT INTO customers (
customer_id,
customer_name,
city,
gender,
signup_date,
customer_email,
customer_phone_number
)
VALUES
(1,'Aarav Sharma','Delhi','Male','2026-01-15','aarav.sharma@techmail.com',9876543210),
(2,'Ananya Roy','Mumbai','Female','2026-02-08','ananya.roy@techmail.com',9123456781 ),
(3,'Rohan Gupta','Kolkata','Male','2026-02-25','rohan.gupta@techmail.com',9832104567),
(4,'Sneha Iyer','Bangalore','Female','2026-03-14','sneha.iyer@techmail.com',9987654321),
(5,'Arjun Nair','Hyderabad','Male','2026-04-06','arjun.nair@techmail.com',9012345678),
(6,'Meera Kapoor','Pune','Female','2026-04-28','meera.kapoor@techmail.com',9765432109),
(7,'Karan Singh','Chennai','Male','2026-05-12','karan.singh@techmail.com', 9345678901 ),
(8,'Priyanka Das','Ahmedabad','Female','2026-06-01','priyanka.das@techmail.com',9871203456),
(9,'Vikram Joshi','Jaipur','Male','2026-06-19','vikram.joshi@techmail.com',9456781230 ),
(10,'Ishita Bose','Bangalore','Female','2026-07-03','ishita.bose@techmail.com',9898765432 ),
(11,'Aditya Mehta','Lucknow','Male','2026-08-03','aditya.mehta@techmail.com',9812345670 ),
(12,'Neha Verma','Ahmedabad','Female','2026-08-23','neha.verma@techmail.com',9034567891),
(13,'Ritwik Chatterjee','Kolkata','Male','2026-08-25','ritwik.chatterjee@techmail.com',9873456120),
(14,'Pooja Kulkarni','Pune','Female','2026-09-05','pooja.kulkarni@techmail.com',9654321789),
(15,'Siddharth Rao','Jaipur','Male','2026-09-12','siddharth.rao@techmail.com',9789012345),
(16,'Ankita Ghosh','Kolkata','Female','2026-09-21','ankita.ghosh@techmail.com',9432109876),
(17,'Dev Patel','Pune','Male','2026-10-05','dev.patel@techmail.com',9867543210),
(18,'Riya Banerjee','Hyderabad','Female','2026-10-15','riya.banerjee@techmail.com',9901234567),
(19,'Harsh Agarwal','Delhi','Male','2026-10-20','harsh.agarwal@techmail.com',9823456701 ),
(20,'Nisha Menon','Lucknow','Female','2026-11-15','nisha.menon@techmail.com',9712345608);

SELECT * FROM customers;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

SELECT DATE_TRUNC('month', signup_date) AS signup_month,
COUNT(*) AS new_customers
FROM customers
GROUP BY signup_month
ORDER BY signup_month;