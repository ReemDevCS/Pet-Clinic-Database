INSERT INTO owner VALUES
(10000, 'Reem', 'Wajih', 'reem@example.com', 'Ashoor', 'Riyadh'),
(10001, 'Layan', 'Alrasheed', 'layan@example.com', 'Hattin', 'Riyadh'),
(10002, 'Ghala', 'Aljubayri', 'ghala@example.com', 'Al-Aarid', 'Riyadh'),
(10003, 'Jana', 'Alsayed', 'jana@example.com', 'Alnarges', 'Riyadh'),
(10004, 'Fatimah', 'Alhabashi', 'fatimah@example.com', 'Al-Olaya', 'Riyadh');

INSERT INTO ownerphone VALUES
(10000, '0501111111'),
(10001, '0502222222'),
(10002, '0503333333'),
(10003, '0504444444'),
(10004, '0505555555');

INSERT INTO pet VALUES
(1, 'SAAD', 'Cat', 'Persian', DATE '2020-01-01', 10000),
(2, 'LUNA', 'Cat', 'Siamese', DATE '2019-09-09', 10001),
(3, 'LULU', 'Cat', 'Shirazi', DATE '2022-02-01', 10002),
(4, 'COCO', 'Bird', 'Canary', DATE '2025-05-10', 10003),
(5, 'MILA', 'Dog', 'Husky', DATE '2018-08-08', 10004);

INSERT INTO veterinarian VALUES
(10, 'Ahmad Algamdi', 'General Care', DATE '2020-03-03', 8000),
(20, 'Mohammed Alotaibi', 'Surgery', DATE '2021-02-03', 12000),
(30, 'Sara Alzahrani', 'General Care', DATE '2022-06-07', 9000),
(40, 'Fatimah Aldosari', 'General Care', DATE '2022-09-08', 8000),
(50, 'Faisal Alshehri', 'Surgery', DATE '2019-05-04', 13000);

INSERT INTO appointment VALUES
(100, DATE '2026-11-01', '14:00', 'Vaccination', 500, 1, 10),
(200, DATE '2026-09-03', '05:00', 'Surgery follow-up', 200, 2, 20),
(300, DATE '2026-11-05', '07:00', 'General checkup', 100, 3, 30),
(400, DATE '2026-06-06', '09:00', 'Vaccination', 600, 4, 40),
(500, DATE '2026-11-02', '10:00', 'Skin allergy', 1000, 5, 50);

INSERT INTO medicine VALUES
(11001, 'Amoxicillin', 25.50, 80),
(22002, 'Ivermectin', 18.00, 12),
(33003, 'Meloxicam', 40.00, 45),
(44004, 'Dental Gel', 30.00, 15),
(55005, 'Vitamin Syrup', 22.75, 60);

INSERT INTO prescription VALUES
(100, 11001, '1 teaspoon once a day', 7),
(200, 22002, 'Apply once a day', 5),
(300, 33003, '1 tablet once a day', 3),
(400, 44004, '1 tablet twice a day', 7),
(500, 55005, '1 ml once a day', 10);