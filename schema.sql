-- This database manages clients, services, appointments, and weekly availability
-- for a small tutoring and fitness business.
-- It is designed to track client information, the specific services offered,
-- and when each appointment takes place.

-- Drop existing objects so the schema can be recreated cleanly
DROP VIEW IF EXISTS appointment_details;

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS availability;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS services;

-- Stores each client served by the business
CREATE TABLE clients (
    client_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    age INTEGER NOT NULL CHECK (age >= 0),
    gender TEXT NOT NULL CHECK (
        gender IN ('male', 'female', 'prefer_not_to_say')
    ),
    client_type TEXT NOT NULL CHECK (
        client_type IN ('child', 'adult')
    ),
    special_accommodations TEXT NOT NULL CHECK (
        special_accommodations IN ('yes', 'no')
    )
);

-- Stores each specific service offered by the business
-- The category groups services into tutoring or fitness
CREATE TABLE services (
    service_id INTEGER PRIMARY KEY,
    service_name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL CHECK (
        category IN ('tutoring', 'fitness')
    )
);

-- Stores the weekly days and hours the business is available
-- The business is open Monday through Friday only
CREATE TABLE availability (
    availability_id INTEGER PRIMARY KEY,
    day_of_week TEXT NOT NULL UNIQUE CHECK (
        day_of_week IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday')
    ),
    start_time TEXT NOT NULL,
    end_time TEXT NOT NULL
);

-- Stores each appointment between a client and a service
CREATE TABLE appointments (
    appointment_id INTEGER PRIMARY KEY,
    client_id INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    appointment_date DATE NOT NULL,
    start_time TEXT NOT NULL,
    duration_minutes INTEGER NOT NULL CHECK (
        duration_minutes BETWEEN 30 AND 180
    ),
    notes TEXT,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- Speeds up searches for appointments by client
CREATE INDEX idx_appointments_client_id
ON appointments(client_id);

-- Speeds up searches for appointments by service
CREATE INDEX idx_appointments_service_id
ON appointments(service_id);

-- Speeds up searches for appointments by date
CREATE INDEX idx_appointments_date
ON appointments(appointment_date);

-- Combines appointment, client, and service information into one readable view
CREATE VIEW appointment_details AS
SELECT
    appointments.appointment_id,
    clients.first_name || ' ' || clients.last_name AS client_name,
    clients.age,
    clients.gender,
    clients.client_type,
    clients.special_accommodations,
    services.service_name,
    services.category,
    appointments.appointment_date,
    appointments.start_time,
    appointments.duration_minutes,
    appointments.notes
FROM appointments
JOIN clients
    ON appointments.client_id = clients.client_id
JOIN services
    ON appointments.service_id = services.service_id;
