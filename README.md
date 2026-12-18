# Event Management System | MySQL Project

## Project Overview

The **Event Management System** is a MySQL database project designed to manage venues, organizers, events, attendees, ticket bookings, and payments. It demonstrates relational database design and SQL queries for retrieving, organizing, and analyzing event information.

## Project Objectives

- Store event, venue, organizer, and attendee details.
- Record ticket bookings and payment information.
- Connect related tables using primary keys and foreign keys.
- Practice SQL operations, joins, subqueries, aggregations, and window functions.
- Generate reports such as event revenue, ticket registrations, and booking status.

## Technologies Used

- **Database:** MySQL 8.0+ (for CTEs and window functions)
- **Language:** SQL
- **Tools:** MySQL Workbench or another MySQL-compatible SQL client

## Database Structure

**Database name:** `event_management`

The database contains **6 tables**:

| Table | Primary Key | Purpose |
| --- | --- | --- |
| `venues` | `venue_id` | Stores venue name, location, and capacity. |
| `organizers` | `organizer_id` | Stores organizer contact details. |
| `attendees` | `attendee_id` | Stores attendee names and contact information. |
| `events` | `event_id` | Stores event dates, ticket prices, and seat availability. |
| `tickets` | `ticket_id` | Stores bookings and their confirmation status. |
| `payments` | `payment_id` | Stores ticket payment amounts, status, and dates. |

### Table Relationships

- `events.venue_id` references `venues.venue_id`.
- `events.organizer_id` references `organizers.organizer_id`.
- `tickets.event_id` references `events.event_id`.
- `tickets.attendee_id` references `attendees.attendee_id`.
- `payments.ticket_id` references `tickets.ticket_id`.
- The unique constraint on `(event_id, attendee_id)` in `tickets` prevents the same attendee from having multiple ticket records for the same event.

## Sample Data

The script inserts the following sample records:

| Table | Records |
| --- | ---: |
| `venues` | 8 |
| `organizers` | 6 |
| `attendees` | 8 |
| `events` | 10 |
| `tickets` | 12 |
| `payments` | 12 |

Some events have no ticket bookings, allowing outer join examples to return useful results. One attendee has a missing email address so the `COALESCE()` example is meaningful.

## SQL Concepts Covered

1. **Database and table creation:** `CREATE DATABASE`, `CREATE TABLE`, and foreign keys.
2. **CRUD operations:** `INSERT`, `SELECT`, `UPDATE`, and `DELETE` inside a transaction that is rolled back.
3. **Filtering:** `WHERE`, `AND`, `OR`, and `NOT`.
4. **Sorting and grouping:** `ORDER BY`, `GROUP BY`, and `HAVING`.
5. **Aggregate functions:** `SUM()`, `COUNT()`, `AVG()`, `MAX()`, and `MIN()`.
6. **Joins:** `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
7. **Subqueries and CTEs:** Compare event revenue against average revenue.
8. **Date functions:** `CURRENT_DATE()`, `DATE_SUB()`, `MONTHNAME()`, `DATEDIFF()`, and `DATE_FORMAT()`.
9. **String and null handling:** `UPPER()`, `TRIM()`, and `COALESCE()`.
10. **Window functions:** `RANK()` and cumulative `SUM() OVER (...)`.
11. **Conditional logic:** `CASE` expressions for demand levels and payment labels.

## Example Queries

### 1. Find events in Mumbai from today onward

```sql
SELECT e.event_name, e.event_date, v.location
FROM events AS e
JOIN venues AS v ON e.venue_id = v.venue_id
WHERE v.location = 'mumbai'
  AND e.event_date >= CURRENT_DATE()
ORDER BY e.event_date;
```

### 2. Find the top five events by successful payment revenue

```sql
SELECT e.event_name, SUM(p.amount_paid) AS total_revenue
FROM events AS e
JOIN tickets AS t ON e.event_id = t.event_id
JOIN payments AS p ON t.ticket_id = p.ticket_id
WHERE p.payment_status = 'success'
GROUP BY e.event_id, e.event_name
ORDER BY total_revenue DESC
LIMIT 5;
```

### 3. Find events with no ticket bookings

```sql
SELECT e.event_name
FROM tickets AS t
RIGHT JOIN events AS e ON t.event_id = e.event_id
WHERE t.ticket_id IS NULL;
```

### 4. Rank events by revenue

```sql
WITH event_revenue AS (
    SELECT e.event_id, e.event_name,
           SUM(CASE WHEN p.payment_status = 'success'
                    THEN p.amount_paid ELSE 0 END) AS revenue
    FROM events AS e
    LEFT JOIN tickets AS t ON e.event_id = t.event_id
    LEFT JOIN payments AS p ON t.ticket_id = p.ticket_id
    GROUP BY e.event_id, e.event_name
)
SELECT event_name, revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank,
       SUM(revenue) OVER (ORDER BY event_id) AS running_revenue
FROM event_revenue;
```

## How to Run the Project

1. Open **MySQL Workbench** and connect to a MySQL server.
2. Save the SQL script from this project as `event_management.sql`.
3. Open that `.sql` file in MySQL Workbench.
4. Execute the entire script to create the database, tables, sample data, and example query results.
5. To explore the records, run:

```sql
USE event_management;
SELECT * FROM events;
SELECT * FROM tickets;
SELECT * FROM payments;
```

> **Important:** The original script uses `DROP TABLE IF EXISTS`, so running it again removes and recreates the project tables and their data. Use it only on a practice database.

## Important Notes

- The `tickets` table supports `confirmed`, `cancelled`, and `pending` booking statuses.
- The `payments` table supports `success`, `failed`, and `pending` payment statuses.
- Revenue calculations include **successful payments only**.
- Queries using `CURRENT_DATE()` and `CURRENT_TIMESTAMP()` depend on when the script is executed, so date-based results can change.
- `available_seats` is stored as sample data; the provided script does **not** automatically update it when bookings are added or cancelled.
- The sample counts and queries are intended for SQL learning and demonstration, not a complete production booking system.

## Learning Outcome

This project demonstrates how to design a relational MySQL database and use SQL to manage and analyze event bookings, payments, organizer details, and venue data.
