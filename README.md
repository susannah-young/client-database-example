# Design Document

By Susannah Young

Video overview: https://youtu.be/e-e7d93HuxE

## Scope

The purpose of this database is to manage clients, services, appointments, and weekly availability for a small tutoring and fitness business. The database allows the business owner to track which clients receive specific services, when appointments occur, and what days and times the business operates.

The database includes the following entities within its scope:

- Clients served by the business
- Services offered by the business
- Appointments scheduled between clients and services
- Weekly business availability

Clients represent individuals receiving tutoring or fitness services. Services represent the specific types of tutoring and fitness support offered by the business. Appointments represent scheduled sessions between a client and a service. Availability represents the business hours during which appointments may occur.

The database intentionally excludes several aspects of the real business to keep the design focused and manageable. For example, the database does not include payment tracking, billing systems, detailed progress reports, attendance tracking, or recurring appointment systems. These features could be added in a more complex system but are outside the scope of this project.

## Functional Requirements

Users of this database should be able to:

- Store information about clients receiving services
- Store the types of tutoring and fitness services offered
- Schedule appointments between clients and services
- Record notes about each appointment session
- View business availability during the week
- Query appointments by service type, category, or client
- Identify which services clients are receiving

The database is not designed to support financial transactions, billing systems, automated scheduling, or long-term progress tracking. It also does not automatically generate recurring appointments, even though many clients meet on a weekly schedule in practice.

## Representation

### Entities

The database represents four main entities: `clients`, `services`, `appointments`, and `availability`.

#### Clients

The `clients` table stores information about each client served by the business. Attributes include:

- `client_id`
- `first_name`
- `last_name`
- `age`
- `gender`
- `client_type`
- `special_accommodations`

The `client_id` serves as the primary key and uniquely identifies each client.

The `age` attribute is stored as an integer and includes a check constraint to prevent negative values. The `gender` attribute allows the values `male`, `female`, and `prefer_not_to_say` to reflect realistic intake form options. The `client_type` attribute distinguishes between child and adult clients. The `special_accommodations` attribute indicates whether a client requires additional support.

These constraints help ensure consistent and valid data entry.

#### Services

The `services` table stores the specific services offered by the business. Attributes include:

- `service_id`
- `service_name`
- `category`

The `service_id` serves as the primary key.

The `service_name` attribute stores the exact service, such as Math Tutoring or Corrective Exercise. The `category` attribute groups services into broader categories of `tutoring` or `fitness`. This structure allows the database to analyze both specific services and broader service types.

#### Appointments

The `appointments` table stores each scheduled appointment between a client and a service. Attributes include:

- `appointment_id`
- `client_id`
- `service_id`
- `appointment_date`
- `start_time`
- `duration_minutes`
- `notes`

The `appointment_id` serves as the primary key.

The `client_id` and `service_id` attributes are foreign keys referencing the `clients` and `services` tables. These keys ensure that each appointment is associated with a valid client and service.

The `duration_minutes` attribute includes a constraint that limits values to a realistic session length. The `notes` attribute allows appointment-specific information to be recorded.

#### Availability

The `availability` table represents the weekly operating hours of the business. Attributes include:

- `availability_id`
- `day_of_week`
- `start_time`
- `end_time`

Each row represents a weekday and the hours during which appointments may be scheduled. The table includes a constraint limiting the days to Monday through Friday, reflecting the business schedule.

### Relationships

The relationships between entities are represented through foreign keys in the database.

One client may have many appointments.
One service may appear in many appointments.
Each appointment belongs to one client and one service.

This creates a many-to-one relationship between appointments and both clients and services.

An Entity Relationship Diagram for the database would look like:

![ER DIAGRAM](er_diagram.png)

The `availability` table is independent and represents the operating schedule of the business rather than a relationship between clients and services.

## Optimizations

Several optimizations were implemented to improve the efficiency and usability of the database.

Indexes were created on the `appointments` table for `client_id`, `service_id`, and `appointment_date`. These indexes improve query performance when searching for appointments by client, service, or date.

A view named `appointment_details` was also created. This view joins the `clients`, `services`, and `appointments` tables into a single readable result. The view simplifies common queries by eliminating the need to repeatedly write join statements across multiple tables.

These optimizations improve the speed of queries and make the database easier to use.

## Limitations

This database represents a simplified model of a tutoring and fitness scheduling system.

Several aspects of the real business are not included. The database does not track payments, billing, attendance, or long-term client progress. It also does not implement a recurring appointment system, even though many clients meet weekly in practice.

Additionally, the database stores fictional client data only and is not intended to manage real client records.

Future improvements could include tables for payments, progress tracking, recurring scheduling, or expanded reporting features.
