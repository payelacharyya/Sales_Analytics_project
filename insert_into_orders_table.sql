SELECT * FROM orders;

INSERT INTO orders
(order_id, customer_id, order_date, payment_method, order_status)
VALUES
(1001,1,'2026-02-05','UPI','Delivered'),
(1002,5,'2026-02-08','Credit Card','Delivered'),
(1003,3,'2026-02-10','Debit Card','Cancelled'),
(1004,8,'2026-02-15','UPI','Delivered'),
(1005,2,'2026-02-18','Cash','Delivered'),
(1006,10,'2026-02-22','UPI','Shipped'),
(1007,6,'2026-02-25','Credit Card','Processing'),
(1008,15,'2026-02-27','Debit Card','Delivered'),
(1009,12,'2026-03-02','UPI','Placed'),
(1010,9,'2026-03-05','Credit Card','Delivered');

INSERT INTO orders
(order_id, customer_id, order_date, payment_method, order_status)
VALUES
(1011,4,'2026-03-08','UPI','Delivered'),
(1012,7,'2026-03-10','Debit Card','Delivered'),
(1013,11,'2026-03-14','Credit Card','Delivered'),
(1014,13,'2026-03-18','UPI','Shipped'),
(1015,16,'2026-03-20','Cash','Delivered'),
(1016,18,'2026-03-23','UPI','Processing'),
(1017,20,'2026-03-26','Credit Card','Delivered'),
(1018,14,'2026-03-28','Debit Card','Cancelled'),
(1019,17,'2026-04-02','UPI','Delivered'),
(1020,19,'2026-04-05','Credit Card','Placed');

INSERT INTO orders
(order_id, customer_id, order_date, payment_method, order_status)
VALUES
(1021,2,'2026-04-08','UPI','Delivered'),
(1022,9,'2026-04-11','Debit Card','Delivered'),
(1023,5,'2026-04-15','Credit Card','Delivered'),
(1024,1,'2026-04-18','UPI','Delivered'),
(1025,10,'2026-04-21','Cash','Cancelled'),
(1026,6,'2026-04-25','UPI','Shipped'),
(1027,12,'2026-04-28','Credit Card','Delivered'),
(1028,8,'2026-05-02','Debit Card','Processing'),
(1029,15,'2026-05-05','UPI','Delivered'),
(1030,18,'2026-05-08','Credit Card','Delivered');

INSERT INTO orders
(order_id, customer_id, order_date, payment_method, order_status)
VALUES
(1031,3,'2026-05-10','UPI','Delivered'),
(1032,7,'2026-05-14','Credit Card','Delivered'),
(1033,11,'2026-05-18','Debit Card','Delivered'),
(1034,13,'2026-05-21','UPI','Shipped'),
(1035,16,'2026-05-25','Cash','Delivered'),
(1036,20,'2026-05-28','UPI','Delivered'),
(1037,4,'2026-06-02','Credit Card','Processing'),
(1038,9,'2026-06-05','Debit Card','Delivered'),
(1039,14,'2026-06-08','UPI','Delivered'),
(1040,17,'2026-06-12','Credit Card','Placed');

SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


INSERT INTO orders
(order_id, customer_id, order_date, payment_method, order_status)
VALUES
(1041,5,'2026-06-15','UPI','Delivered'),
(1042,10,'2026-06-18','Debit Card','Delivered'),
(1043,2,'2026-06-21','Credit Card','Delivered'),
(1044,8,'2026-06-24','UPI','Shipped'),
(1045,12,'2026-06-27','Cash','Delivered'),
(1046,15,'2026-07-01','UPI','Processing'),
(1047,18,'2026-07-04','Credit Card','Delivered'),
(1048,1,'2026-07-08','Debit Card','Delivered'),
(1049,6,'2026-07-12','UPI','Delivered'),
(1050,19,'2026-07-15','Credit Card','Cancelled');