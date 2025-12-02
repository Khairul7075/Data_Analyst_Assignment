INSERT INTO clinics VALUES
('cnc-0100001','XYZ clinic','lorem','ipsum','dolor'),
('cnc-0100002','ABC clinic','lorem','ipsum','dolor');

INSERT INTO customer VALUES
('cust-001','Jon Doe','97XXXXXXXX'),
('cust-002','Mary Major','98XXXXXXXX');

INSERT INTO clinic_sales VALUES
('ord-001','cust-001','cnc-0100001',24999,'2021-09-23 12:03:22','sodat'),
('ord-002','cust-002','cnc-0100002',18000,'2021-09-23 14:00:00','online');

INSERT INTO expenses VALUES
('exp-001','cnc-0100001','first-aid supplies',557,'2021-09-23 07:36:48'),
('exp-002','cnc-0100002','rent',5000,'2021-09-23 09:00:00');
