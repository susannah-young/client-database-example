-- Insert the specific services offered by the business
INSERT INTO services (service_name, category)
VALUES
('Math Tutoring', 'tutoring'),
('Reading Tutoring', 'tutoring'),
('Writing Tutoring', 'tutoring'),
('Science Tutoring', 'tutoring'),
('Nutrition Coaching', 'fitness'),
('Weight Loss Coaching', 'fitness'),
('Corrective Exercise', 'fitness');

-- Insert the weekly business availability
INSERT INTO availability (day_of_week, start_time, end_time)
VALUES
('Monday', '09:00', '17:00'),
('Tuesday', '09:00', '17:00'),
('Wednesday', '09:00', '17:00'),
('Thursday', '09:00', '17:00'),
('Friday', '09:00', '17:00');

-- Insert fictional clients
INSERT INTO clients (first_name, last_name, age, gender, client_type, special_accommodations)
VALUES
('Emma', 'Carter', 10, 'female', 'child', 'yes'),
('Liam', 'Brooks', 12, 'male', 'child', 'no'),
('Sophia', 'Reed', 9, 'female', 'child', 'yes'),
('Noah', 'Hayes', 14, 'male', 'child', 'no'),
('Ava', 'Mitchell', 11, 'female', 'child', 'no'),
('Ethan', 'Parker', 13, 'male', 'child', 'yes'),
('Mia', 'Collins', 8, 'female', 'child', 'yes'),
('James', 'Turner', 32, 'male', 'adult', 'no'),
('Olivia', 'Bennett', 29, 'female', 'adult', 'no'),
('Taylor', 'Morgan', 15, 'prefer_not_to_say', 'child', 'yes');

-- Insert fictional appointments
INSERT INTO appointments (client_id, service_id, appointment_date, start_time, duration_minutes, notes)
VALUES
(1, 1, '2026-03-16', '10:00', 60, 'Weekly Monday math session focused on multiplication and word problems'),
(2, 4, '2026-03-16', '11:30', 60, 'Weekly science tutoring session for test review'),
(3, 2, '2026-03-17', '09:30', 45, 'Weekly reading practice focused on fluency'),
(4, 7, '2026-03-17', '14:00', 60, 'Weekly corrective exercise session for posture and mobility'),
(5, 3, '2026-03-18', '10:30', 60, 'Weekly writing tutoring session on sentence structure'),
(6, 1, '2026-03-18', '13:00', 60, 'Weekly math tutoring focused on fractions'),
(7, 2, '2026-03-19', '09:00', 45, 'Weekly reading comprehension support'),
(8, 6, '2026-03-19', '15:00', 60, 'Weekly weight loss coaching and progress check-in'),
(9, 7, '2026-03-20', '10:00', 60, 'Weekly corrective exercise for lower back discomfort'),
(10, 5, '2026-03-20', '11:30', 45, 'Weekly nutrition coaching for healthier meal planning');

-- Show all clients
SELECT *
FROM clients;

-- Show all services
SELECT *
FROM services;

-- Show all availability
SELECT *
FROM availability;

-- Show all appointment details using the view
SELECT *
FROM appointment_details
ORDER BY appointment_date, start_time;

-- Find all tutoring appointments
SELECT client_name, service_name, appointment_date, start_time
FROM appointment_details
WHERE category = 'tutoring'
ORDER BY appointment_date, start_time;

-- Find all fitness appointments
SELECT client_name, service_name, appointment_date, start_time
FROM appointment_details
WHERE category = 'fitness'
ORDER BY appointment_date, start_time;

-- Count clients by type
SELECT client_type, COUNT(*) AS total_clients
FROM clients
GROUP BY client_type;

-- Count clients by gender
SELECT gender, COUNT(*) AS total_clients
FROM clients
GROUP BY gender
ORDER BY total_clients DESC, gender;

-- Count clients needing special accommodations
SELECT special_accommodations, COUNT(*) AS total_clients
FROM clients
GROUP BY special_accommodations;

-- Count appointments by service
SELECT services.service_name, COUNT(appointments.appointment_id) AS total_appointments
FROM appointments
JOIN services ON appointments.service_id = services.service_id
GROUP BY services.service_name
ORDER BY total_appointments DESC, services.service_name;

-- Show appointments for child clients only
SELECT client_name, age, service_name, appointment_date, start_time
FROM appointment_details
WHERE client_type = 'child'
ORDER BY appointment_date, start_time;

-- Show clients receiving fitness services
SELECT DISTINCT client_name, service_name
FROM appointment_details
WHERE category = 'fitness'
ORDER BY client_name;

-- Update one appointment note
UPDATE appointments
SET notes = 'Updated: weekly reading session showed improved fluency and confidence'
WHERE appointment_id = 3;

-- Verify the update
SELECT *
FROM appointment_details
WHERE appointment_id = 3;

-- Delete one fictional appointment
DELETE FROM appointments
WHERE appointment_id = 10;

-- Verify the delete
SELECT *
FROM appointment_details
ORDER BY appointment_id;
