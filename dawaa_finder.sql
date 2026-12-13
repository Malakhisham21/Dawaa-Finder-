CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialty VARCHAR(100),
    phone VARCHAR(30)
);

CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    phone VARCHAR(30),
    address VARCHAR(260)
);

CREATE TABLE pharmacy (
    pharmacy_id INT PRIMARY KEY,
    pharmacy_name VARCHAR(60),
    pharmacy_location VARCHAR(300),
    phone VARCHAR(30)
);

CREATE TABLE active_ingredient (
    ingredient_id INT PRIMARY KEY,
    ingredient_name VARCHAR(250),
    description TEXT
);

CREATE TABLE medication (
    medication_id INT PRIMARY KEY,
    brand_name VARCHAR(200),
    dosage VARCHAR(60),
    form VARCHAR(30),
    ingredient_id INT,
    FOREIGN KEY (ingredient_id) REFERENCES active_ingredient(ingredient_id)
);

CREATE TABLE prescription (
    prescription_id INT PRIMARY KEY,
    prescription_date DATE,
    dosage_notes TEXT,
    doctor_id INT,
    patient_id INT,
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

CREATE TABLE request (
    request_id INT PRIMARY KEY,
    status VARCHAR(40),
    created_at TIMESTAMP,
    total_price DECIMAL(10,2),
    patient_id INT,
    pharmacy_id INT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (pharmacy_id) REFERENCES pharmacy(pharmacy_id)
);

CREATE TABLE Request_Medication (
    request_id INT,
    medication_id INT,
    PRIMARY KEY (request_id, medication_id),
    FOREIGN KEY (request_id) REFERENCES Request(request_id),
    FOREIGN KEY (medication_id) REFERENCES Medication(medication_id)
);

CREATE TABLE delivery (
    delivery_id INT PRIMARY KEY,
    driver_name VARCHAR(100),
    phone VARCHAR(30),
    vehicle_type VARCHAR(40),
    request_id INT UNIQUE,
    FOREIGN KEY (request_id) REFERENCES Request(request_id)
);

CREATE TABLE pharmacy_stock (
    stock_id INT PRIMARY KEY,
    quantity_available INT,
    pharmacy_id INT,
    medication_id INT,
    UNIQUE (pharmacy_id, medication_id),
    FOREIGN KEY (pharmacy_id) REFERENCES pharmacy(pharmacy_id),
    FOREIGN KEY (medication_id) REFERENCES medication(medication_id)
);

INSERT INTO doctor (doctor_id, doctor_name, specialty, phone)
VALUES
(1, 'Ahmed Mohamed', 'Cardiology', '01010000001'),
(2, 'Mohamed Ali', 'Pediatrics', '01010000002'),
(3, 'Sara Hassan', 'Dermatology', '01010000003'),
(4, 'Omar Khaled', 'Neurology', '01010000004'),
(5, 'Mona Ibrahim', 'Ophthalmology', '01010000005'),
(6, 'Youssef Samir', 'Orthopedics', '01010000006'),
(7, 'Nour Ahmed', 'Dentistry', '01010000007'),
(8, 'Hany Mahmoud', 'Internal Medicine', '01010000008'),
(9, 'Salma Adel', 'Gynecology', '01010000009'),
(10, 'Karim Mostafa', 'ENT', '01010000010'),
(11, 'Amr Hassan', 'Cardiology', '01010000011'),
(12, 'Mai Mohamed', 'Pediatrics', '01010000012'),
(13, 'Tarek Ali', 'Neurology', '01010000013'),
(14, 'Dina Samir', 'Dermatology', '01010000014'),
(15, 'Khaled Nabil', 'Surgery', '01010000015'),
(16, 'Reem Ashraf', 'Psychiatry', '01010000016'),
(17, 'Mostafa Adel', 'Urology', '01010000017'),
(18, 'Heba Mahmoud', 'Ophthalmology', '01010000018'),
(19, 'Fady George', 'Orthopedics', '01010000019'),
(20, 'Laila Hassan', 'Internal Medicine', '01010000020');

INSERT INTO patient (patient_id, patient_name, phone, address)
VALUES
(1, 'Ali Mohamed', '01110000001', 'Nasr City, Cairo'),
(2, 'Sara Ahmed', '01110000002', 'Maadi, Cairo'),
(3, 'Omar Hassan', '01110000003', 'Dokki, Giza'),
(4, 'Mona Ali', '01110000004', 'Heliopolis, Cairo'),
(5, 'Youssef Khaled', '01110000005', '6th October, Giza'),
(6, 'Nour Samir', '01110000006', 'Zamalek, Cairo'),
(7, 'Karim Adel', '01110000007', 'Shubra, Cairo'),
(8, 'Salma Ibrahim', '01110000008', 'Faisal, Giza'),
(9, 'Hany Mostafa', '01110000009', 'Mansoura, Dakahlia'),
(10, 'Reem Mahmoud', '01110000010', 'Tanta, Gharbia'),
(11, 'Amr Nabil', '01110000011', 'Nasr City, Cairo'),
(12, 'Dina Ashraf', '01110000012', 'Maadi, Cairo'),
(13, 'Tarek Samir', '01110000013', 'Alexandria'),
(14, 'Mai Hassan', '01110000014', 'Faisal, Giza'),
(15, 'Fady George', '01110000015', 'Heliopolis, Cairo'),
(16, 'Laila Mostafa', '01110000016', 'Mokattam, Cairo'),
(17, 'Heba Adel', '01110000017', 'Shubra, Cairo'),
(18, 'Mostafa Ali', '01110000018', 'Alexandria'),
(19, 'Khaled Ibrahim', '01110000019', 'Dokki, Giza'),
(20, 'Nadia Mohamed', '01110000020', 'Mansoura, Dakahlia');

INSERT INTO pharmacy (pharmacy_id, pharmacy_name, pharmacy_location, phone)
VALUES
(1, 'El Ezaby Pharmacy', 'Nasr City, Cairo', '01210000001'),
(2, '19011 Pharmacy', 'Maadi, Cairo', '01210000002'),
(3, 'Seif Pharmacy', 'Dokki, Giza', '01210000003'),
(4, 'Roshdy Pharmacy', 'Alexandria', '01210000004'),
(5, 'Care Pharmacy', 'Heliopolis, Cairo', '01210000005'),
(6, 'Health Plus Pharmacy', '6th October, Giza', '01210000006'),
(7, 'Life Pharmacy', 'Zamalek, Cairo', '01210000007'),
(8, 'Future Pharmacy', 'Shubra, Cairo', '01210000008'),
(9, 'Al Amal Pharmacy', 'Faisal, Giza', '01210000009'),
(10, 'Nour Pharmacy', 'Mansoura, Dakahlia', '01210000010'),
(11, 'Green Pharmacy', 'Tanta, Gharbia', '01210000011'),
(12, 'Royal Pharmacy', 'Mokattam, Cairo', '01210000012'),
(13, 'Smart Pharmacy', 'Nasr City, Cairo', '01210000013'),
(14, 'United Pharmacy', 'Maadi, Cairo', '01210000014'),
(15, 'White Pharmacy', 'Alexandria', '01210000015'),
(16, 'Golden Pharmacy', 'Dokki, Giza', '01210000016'),
(17, 'Modern Pharmacy', 'Heliopolis, Cairo', '01210000017'),
(18, 'Family Pharmacy', 'Shubra, Cairo', '01210000018'),
(19, 'Trust Pharmacy', '6th October, Giza', '01210000019'),
(20, 'Sun Pharmacy', 'Mansoura, Dakahlia', '01210000020');

INSERT INTO active_ingredient (ingredient_id, ingredient_name, description)
VALUES
(1, 'Paracetamol', 'Pain reliever and fever reducer'),
(2, 'Ibuprofen', 'Pain reliever and anti-inflammatory'),
(3, 'Cetirizine', 'Antihistamine for allergy symptoms'),
(4, 'Amoxicillin', 'Antibiotic used for bacterial infections'),
(5, 'Omeprazole', 'Reduces stomach acid'),
(6, 'Metformin', 'Used to control blood sugar'),
(7, 'Loratadine', 'Antihistamine for allergies'),
(8, 'Azithromycin', 'Antibiotic for bacterial infections'),
(9, 'Diclofenac', 'Anti-inflammatory medicine'),
(10, 'Aspirin', 'Pain reliever and antiplatelet medicine'),
(11, 'Vitamin C', 'Vitamin supplement'),
(12, 'Vitamin D', 'Supports bone health'),
(13, 'Calcium Carbonate', 'Calcium supplement'),
(14, 'Lansoprazole', 'Reduces stomach acid'),
(15, 'Salbutamol', 'Used for breathing difficulties'),
(16, 'Folic Acid', 'Vitamin B9 supplement'),
(17, 'Ciprofloxacin', 'Antibiotic for bacterial infections'),
(18, 'Atorvastatin', 'Used to manage cholesterol'),
(19, 'Metronidazole', 'Antimicrobial medicine'),
(20, 'Iron Sulfate', 'Iron supplement');

INSERT INTO medication
(medication_id, brand_name, dosage, form, ingredient_id)
VALUES
(1, 'Panadol', '500 mg', 'Tablet', 1),
(2, 'Brufen', '400 mg', 'Tablet', 2),
(3, 'Zyrtec', '10 mg', 'Tablet', 3),
(4, 'Amoxil', '500 mg', 'Capsule', 4),
(5, 'Losec', '20 mg', 'Capsule', 5),
(6, 'Glucophage', '500 mg', 'Tablet', 6),
(7, 'Clarityne', '10 mg', 'Tablet', 7),
(8, 'Zithromax', '500 mg', 'Tablet', 8),
(9, 'Voltaren', '50 mg', 'Tablet', 9),
(10, 'Aspirin Protect', '100 mg', 'Tablet', 10),
(11, 'Cevit', '500 mg', 'Tablet', 11),
(12, 'D-Vit', '1000 IU', 'Capsule', 12),
(13, 'Caltrate', '600 mg', 'Tablet', 13),
(14, 'Lanzor', '30 mg', 'Capsule', 14),
(15, 'Ventolin', '100 mcg', 'Inhaler', 15),
(16, 'Folicare', '5 mg', 'Tablet', 16),
(17, 'Ciprocin', '500 mg', 'Tablet', 17),
(18, 'Lipitor', '20 mg', 'Tablet', 18),
(19, 'Flagyl', '500 mg', 'Tablet', 19),
(20, 'Ferrotron', '100 mg', 'Capsule', 20);

INSERT INTO prescription
(prescription_id, prescription_date, dosage_notes, doctor_id, patient_id)
VALUES
(1, '2026-11-01', 'As directed by doctor', 1, 1),
(2, '2026-11-02', 'Follow medical instructions', 2, 2),
(3, '2026-11-03', 'Take after consultation', 3, 3),
(4, '2026-11-04', 'Follow prescribed dosage', 4, 4),
(5, '2026-11-05', 'Use as prescribed', 5, 5),
(6, '2026-11-06', 'Follow doctor instructions', 6, 6),
(7, '2026-11-07', 'As directed by doctor', 7, 7),
(8, '2026-11-08', 'Follow medical instructions', 8, 8),
(9, '2026-11-09', 'Use as prescribed', 9, 9),
(10, '2026-11-10', 'Follow prescribed dosage', 10, 10),
(11, '2026-11-11', 'As directed by doctor', 11, 11),
(12, '2026-11-12', 'Follow medical instructions', 12, 12),
(13, '2026-11-13', 'Use as prescribed', 13, 13),
(14, '2026-11-14', 'Follow doctor instructions', 14, 14),
(15, '2026-11-15', 'As directed by doctor', 15, 15),
(16, '2026-11-16', 'Follow prescribed dosage', 16, 16),
(17, '2026-11-17', 'Use as prescribed', 17, 17),
(18, '2026-11-18', 'Follow medical instructions', 18, 18),
(19, '2026-11-19', 'As directed by doctor', 19, 19),
(20, '2026-11-20', 'Follow doctor instructions', 20, 20);

INSERT INTO request
(request_id, status, created_at, total_price, patient_id, pharmacy_id)
VALUES
(1, 'Pending', '2026-12-01 09:00:00', 150.00, 1, 1),
(2, 'Completed', '2026-12-01 10:00:00', 200.00, 2, 2),
(3, 'Processing', '2026-12-02 11:00:00', 120.00, 3, 3),
(4, 'Delivered', '2026-12-02 12:00:00', 180.00, 4, 4),
(5, 'Pending', '2026-12-03 13:00:00', 250.00, 5, 5),
(6, 'Completed', '2026-12-03 14:00:00', 90.00, 6, 6),
(7, 'Processing', '2026-12-04 09:30:00', 310.00, 7, 7),
(8, 'Delivered', '2026-12-04 10:30:00', 140.00, 8, 8),
(9, 'Pending', '2026-12-05 11:30:00', 175.00, 9, 9),
(10, 'Completed', '2026-12-05 12:30:00', 220.00, 10, 10),
(11, 'Processing', '2026-12-06 13:30:00', 160.00, 11, 11),
(12, 'Delivered', '2026-12-06 14:30:00', 280.00, 12, 12),
(13, 'Pending', '2026-12-07 09:00:00', 130.00, 13, 13),
(14, 'Completed', '2026-12-07 10:00:00', 190.00, 14, 14),
(15, 'Processing', '2026-12-08 11:00:00', 240.00, 15, 15),
(16, 'Delivered', '2026-12-08 12:00:00', 110.00, 16, 16),
(17, 'Pending', '2026-12-09 13:00:00', 300.00, 17, 17),
(18, 'Completed', '2026-12-09 14:00:00', 210.00, 18, 18),
(19, 'Processing', '2026-12-10 09:00:00', 170.00, 19, 19),
(20, 'Delivered', '2026-12-10 10:00:00', 260.00, 20, 20);

INSERT INTO Request_Medication (request_id, medication_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20);

INSERT INTO delivery
(delivery_id, driver_name, phone, vehicle_type, request_id)
VALUES
(1, 'Mahmoud Ibrahim', '01510000001', 'Motorcycle', 1),
(2, 'Khaled Samir', '01510000002', 'Car', 2),
(3, 'Hassan Adel', '01510000003', 'Motorcycle', 3),
(4, 'Amr Mohamed', '01510000004', 'Car', 4),
(5, 'Tamer Ali', '01510000005', 'Motorcycle', 5),
(6, 'Mostafa Hassan', '01510000006', 'Bicycle', 6),
(7, 'Sherif Ahmed', '01510000007', 'Motorcycle', 7),
(8, 'Fady Nabil', '01510000008', 'Car', 8),
(9, 'Bassem Omar', '01510000009', 'Motorcycle', 9),
(10, 'Yasser Mahmoud', '01510000010', 'Car', 10),
(11, 'Ehab Samir', '01510000011', 'Motorcycle', 11),
(12, 'Adel Ibrahim', '01510000012', 'Bicycle', 12),
(13, 'Ramy Khaled', '01510000013', 'Motorcycle', 13),
(14, 'Wael Mostafa', '01510000014', 'Car', 14),
(15, 'Ayman Hassan', '01510000015', 'Motorcycle', 15),
(16, 'Nader Ali', '01510000016', 'Car', 16),
(17, 'Sameh Mohamed', '01510000017', 'Motorcycle', 17),
(18, 'Mina George', '01510000018', 'Bicycle', 18),
(19, 'Ashraf Adel', '01510000019', 'Car', 19),
(20, 'Rashad Samir', '01510000020', 'Motorcycle', 20);

INSERT INTO pharmacy_stock
(stock_id, quantity_available, pharmacy_id, medication_id)
VALUES
(1, 100, 1, 1),
(2, 80, 2, 2),
(3, 60, 3, 3),
(4, 120, 4, 4),
(5, 90, 5, 5),
(6, 75, 6, 6),
(7, 110, 7, 7),
(8, 50, 8, 8),
(9, 95, 9, 9),
(10, 130, 10, 10),
(11, 85, 11, 11),
(12, 70, 12, 12),
(13, 105, 13, 13),
(14, 65, 14, 14),
(15, 140, 15, 15),
(16, 55, 16, 16),
(17, 115, 17, 17),
(18, 90, 18, 18),
(19, 125, 19, 19),
(20, 100, 20, 20);

--###############################

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM pharmacy;

SELECT * FROM medication;

SELECT * FROM prescription;

SELECT * FROM request;

SELECT * FROM delivery;

SELECT * FROM pharmacy_stock;
--###############################

SELECT * FROM doctor
ORDER BY doctor_id;

SELECT * FROM patient
ORDER BY patient_id;

--Display stock
SELECT
    pharmacy_stock.stock_id,
    pharmacy.pharmacy_name,
    medication.brand_name,
    medication.dosage,
    pharmacy_stock.quantity_available
FROM pharmacy_stock
JOIN pharmacy
    ON pharmacy_stock.pharmacy_id = pharmacy.pharmacy_id
JOIN medication
    ON pharmacy_stock.medication_id = medication.medication_id
ORDER BY pharmacy.pharmacy_name;

--Display requests
SELECT
    request.request_id,
    patient.patient_name,
    pharmacy.pharmacy_name,
    request.status,
    request.created_at,
    request.total_price
FROM request
JOIN patient
    ON request.patient_id = patient.patient_id
JOIN pharmacy
    ON request.pharmacy_id = pharmacy.pharmacy_id
ORDER BY request.created_at DESC;

--Display stock on each pharmacy
SELECT
    pharmacy.pharmacy_id,
    pharmacy.pharmacy_name,
    pharmacy.pharmacy_location,
    pharmacy.phone,
    medication.brand_name,
    pharmacy_stock.quantity_available
FROM pharmacy
JOIN pharmacy_stock
    ON pharmacy.pharmacy_id = pharmacy_stock.pharmacy_id
JOIN medication
    ON pharmacy_stock.medication_id = medication.medication_id
WHERE medication.brand_name ILIKE '%Panadol%'
AND pharmacy_stock.quantity_available > 0
ORDER BY pharmacy_stock.quantity_available DESC;

--UPDATE patient
--SET phone = '01188888888', address = 'Maadi, Cairo'
--WHERE patient_id = 3;

--DELETE FROM prescription WHERE doctor_id = 1;
--DELETE FROM doctor WHERE doctor_id = 1;

--INSERT INTO doctor (doctor_id, doctor_name, specialty, phone)
--VALUES (21, 'Ahmed Samy', 'Pediatrics', '01010000021');
