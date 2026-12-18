-- create the database

create database if not exists event_management;
use event_management;

-- remove the old tables so the script can be run again.

drop table if exists payments;
drop table if exists tickets;
drop table if exists events;
drop table if exists attendees;
drop table if exists organizers;
drop table if exists venues;

-- create the tables and connect them with foreign keys.

CREATE TABLE venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(120) NOT NULL,
    location VARCHAR(120) NOT NULL,
    capacity INT NOT NULL
);

-- create the event management organizers table

CREATE TABLE organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(120) NOT NULL,
    contact_email VARCHAR(255),
    phone_number VARCHAR(30)
);

-- create the event management attendess table

CREATE TABLE attendees (
    attendee_id INT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(255),
    phone_number VARCHAR(30)
);

-- create the event management events table

CREATE TABLE events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(160) NOT NULL,
    event_date DATE NOT NULL,
    venue_id INT NOT NULL,
    organizer_id INT NOT NULL,
    ticket_price DECIMAL(10 , 2 ) NOT NULL,
    total_seats INT NOT NULL,
    available_seats INT NOT NULL,
    FOREIGN KEY (venue_id)
        REFERENCES venues (venue_id),
    FOREIGN KEY (organizer_id)
        REFERENCES organizers (organizer_id)
);

-- create the event management tickets tables

CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY,
    event_id INT NOT NULL,
    attendee_id INT NOT NULL,
    booking_date DATE NOT NULL,
    status ENUM('confirmed', 'cancelled', 'pending') NOT NULL,
    FOREIGN KEY (event_id)
        REFERENCES events (event_id),
    FOREIGN KEY (attendee_id)
        REFERENCES attendees (attendee_id),
    UNIQUE (event_id , attendee_id)
);

-- create the event management payments table

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT NOT NULL,
    amount_paid DECIMAL(10 , 2 ) NOT NULL,
    payment_status ENUM('success', 'failed', 'pending') NOT NULL,
    payment_date DATETIME NOT NULL,
    FOREIGN KEY (ticket_id)
        REFERENCES tickets (ticket_id)
);

-- add sample venues 

insert into venues values

(1, 'cedar hall', 'mumbai', 500),
(2, 'riverfront arena', 'delhi', 900),
(3, 'lotus convention centre', 'bengaluru', 700),
(4, 'harbor auditorium', 'chennai', 450),
(5, 'skyline pavilion', 'hyderabad', 800),
(6, 'maple gardens', 'pune', 350),
(7, 'cultural centre', 'kolkata', 600),
(8, 'lakeside stage', 'jaipur', 400);

-- add a sample data of organizers table

insert into organizers values

(1, 'aarav events', 'aarav@example.com', '9000000001'),
(2, 'bluebird productions', 'bluebird@example.com', '9000000002'),
(3, 'city lights group', 'citylights@example.com', '9000000003'),
(4, 'dawn creative', 'dawn@example.com', '9000000004'),
(5, 'evergreen experiences', 'evergreen@example.com', '9000000005'),
(6, 'festival foundry', 'foundry@example.com', '9000000006');

-- add the sample data of attendees table

insert into attendees values

(1, 'asha rao', 'asha@example.com', '9100000001'),
(2, 'rohan das', 'rohan@example.com', '9100000002'),
(3, 'mira shah', 'mira@example.com', '9100000003'),
(4, 'kabir sen', null, '9100000004'),
(5, 'neha iyer', 'neha@example.com', '9100000005'),
(6, 'arjun bose', 'arjun@example.com', '9100000006'),
(7, 'sara khan', 'sara@example.com', '9100000007'),
(8, 'dev patel', 'dev@example.com', '9100000008');

-- add the sample data of events values table

insert into events values

(1, 'winter music night', '2026-12-20', 1, 1, 1200.00, 500, 80),
(2, 'design futures forum', '2026-12-21', 2, 2, 900.00, 900, 500),
(3, 'food carnival', '2026-12-22', 3, 1, 500.00, 700, 600),
(4, 'chennai jazz sessions', '2026-12-23', 4, 4, 1500.00, 450, 200),
(5, 'technology summit', '2026-12-24', 5, 5, 2000.00, 800, 700),
(6, 'pune art walk', '2026-12-25', 6, 1, 400.00, 350, 300),
(7, 'kolkata book festival', '2026-12-26', 7, 2, 300.00, 600, 500),
(8, 'jaipur heritage concert', '2027-01-10', 8, 3, 1100.00, 400, 300),
(9, 'mumbai makers market', '2027-01-15', 1, 1, 250.00, 500, 450),
(10, 'delhi wellness expo', '2027-01-20', 2, 2, 650.00, 900, 900);

-- some events have no bookings so the outer join examples return rows.

-- add a sample data for a tickets values table

insert into tickets values

(1, 1, 1, current_date(), 'confirmed'),
(2, 1, 2, date_sub(current_date(), interval 2 day), 'confirmed'),
(3, 1, 3, date_sub(current_date(), interval 9 day), 'pending'),
(4, 2, 1, date_sub(current_date(), interval 1 day), 'confirmed'),
(5, 2, 4, date_sub(current_date(), interval 3 day), 'pending'),
(6, 3, 5, date_sub(current_date(), interval 4 day), 'confirmed'),
(7, 3, 6, date_sub(current_date(), interval 5 day), 'confirmed'),
(8, 4, 7, date_sub(current_date(), interval 8 day), 'cancelled'),
(9, 4, 8, date_sub(current_date(), interval 6 day), 'confirmed'),
(10, 5, 2, date_sub(current_date(), interval 10 day), 'confirmed'),
(11, 5, 5, date_sub(current_date(), interval 3 day), 'pending'),
(12, 6, 6, date_sub(current_date(), interval 1 day), 'confirmed');

-- add a sample data of payments values details

insert into payments values

(1, 1, 1200.00, 'success', current_timestamp()),
(2, 2, 1200.00, 'success', current_timestamp()),
(3, 3, 1200.00, 'pending', current_timestamp()),
(4, 4, 900.00, 'success', current_timestamp()),
(5, 5, 900.00, 'pending', current_timestamp()),
(6, 6, 500.00, 'success', current_timestamp()),
(7, 7, 500.00, 'failed', current_timestamp()),
(8, 8, 1500.00, 'failed', current_timestamp()),
(9, 9, 1500.00, 'success', current_timestamp()),
(10, 10, 2000.00, 'success', current_timestamp()),
(11, 11, 2000.00, 'pending', current_timestamp()),
(12, 12, 400.00, 'success', current_timestamp());

-- 1. basic crud examples. the transaction is rolled back after the example.

start transaction;
insert into venues values (99, 'practice venue', 'mumbai', 100);
UPDATE venues 
SET 
    capacity = 120
WHERE
    venue_id = 99;
SELECT 
    *
FROM
    venues
WHERE
    venue_name LIKE '%practice%';
DELETE FROM venues 
WHERE
    venue_id = 99;
rollback;

-- 2. find upcoming events in a city.

SELECT 
    e.event_name, e.event_date, v.location
FROM
    events AS e
        JOIN
    venues AS v ON e.venue_id = v.venue_id
WHERE
    v.location = 'mumbai'
        AND e.event_date >= CURRENT_DATE()
ORDER BY e.event_date;

-- find the five events with the highest successful payment revenue.

SELECT 
    e.event_name, SUM(p.amount_paid) AS total_revenue
FROM
    events AS e
        JOIN
    tickets AS t ON e.event_id = t.event_id
        JOIN
    payments AS p ON t.ticket_id = p.ticket_id
WHERE
    p.payment_status = 'success'
GROUP BY e.event_id , e.event_name
ORDER BY total_revenue DESC
LIMIT 5;

-- find people who booked a ticket in the last seven days.

SELECT DISTINCT
    a.name, t.booking_date
FROM
    attendees AS a
        JOIN
    tickets AS t ON a.attendee_id = t.attendee_id
WHERE
    t.booking_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 7 DAY);

-- 3. use and, or, and not.

SELECT 
    event_name, available_seats, total_seats
FROM
    events
WHERE
    MONTH(event_date) = 12
        AND available_seats > total_seats * 0.5;

SELECT DISTINCT
    a.name
FROM
    attendees AS a
        LEFT JOIN
    tickets AS t ON a.attendee_id = t.attendee_id
        LEFT JOIN
    payments AS p ON t.ticket_id = p.ticket_id
WHERE
    t.ticket_id IS NOT NULL
        OR p.payment_status = 'pending';

SELECT 
    event_name
FROM
    events
WHERE
    NOT available_seats = 0;

-- 4. sort and group results.

SELECT 
    event_name, event_date
FROM
    events
ORDER BY event_date ASC;

SELECT 
    e.event_name, COUNT(t.ticket_id) AS ticket_count
FROM
    events AS e
        LEFT JOIN
    tickets AS t ON e.event_id = t.event_id
GROUP BY e.event_id , e.event_name;

SELECT 
    e.event_name,
    SUM(CASE
        WHEN p.payment_status = 'success' THEN p.amount_paid
        ELSE 0
    END) AS revenue
FROM
    events AS e
        LEFT JOIN
    tickets AS t ON e.event_id = t.event_id
        LEFT JOIN
    payments AS p ON t.ticket_id = p.ticket_id
GROUP BY e.event_id , e.event_name;

-- 5. aggregate functions.

SELECT 
    SUM(amount_paid) AS total_revenue
FROM
    payments
WHERE
    payment_status = 'success';

SELECT 
    e.event_name, COUNT(t.ticket_id) AS attendee_count
FROM
    events AS e
        JOIN
    tickets AS t ON e.event_id = t.event_id
WHERE
    t.status = 'confirmed'
GROUP BY e.event_id , e.event_name
ORDER BY attendee_count DESC
LIMIT 1;

SELECT 
    AVG(ticket_price) AS average_price,
    MAX(ticket_price) AS highest_price,
    MIN(ticket_price) AS lowest_price,
    COUNT(*) AS event_count
FROM
    events;

-- 6. show event details and venue information with inner join.

SELECT 
    e.event_name, v.venue_name, v.location
FROM
    events AS e
        INNER JOIN
    venues AS v ON e.venue_id = v.venue_id;

-- show attendees with tickets that do not have a successful payment.
SELECT 
    a.name, t.ticket_id, p.payment_status
FROM
    attendees AS a
        LEFT JOIN
    tickets AS t ON a.attendee_id = t.attendee_id
        LEFT JOIN
    payments AS p ON t.ticket_id = p.ticket_id
WHERE
    t.ticket_id IS NOT NULL
        AND p.payment_status <> 'success';

-- right join shows events that do not have any tickets.

SELECT 
    e.event_name
FROM
    tickets AS t
        RIGHT JOIN
    events AS e ON t.event_id = e.event_id
WHERE
    t.ticket_id IS NULL;

-- mysql has no full outer join, so use left join to find attendees without tickets.

SELECT 
    a.name
FROM
    attendees AS a
        LEFT JOIN
    tickets AS t ON a.attendee_id = t.attendee_id
WHERE
    t.ticket_id IS NULL;

-- 7. subqueries.

-- first calculate each event's revenue, then compare it with the average.

with event_revenue as (
    select e.event_id, e.event_name, sum(p.amount_paid) as revenue
    from events as e
    join tickets as t on e.event_id = t.event_id
    join payments as p on t.ticket_id = p.ticket_id
    where p.payment_status = 'success'
    group by e.event_id, e.event_name
)
select event_name, revenue
from event_revenue
where revenue > (select avg(revenue) from event_revenue);

-- attendees who booked tickets for more than one event.

SELECT 
    a.name
FROM
    attendees AS a
        JOIN
    tickets AS t ON a.attendee_id = t.attendee_id
GROUP BY a.attendee_id , a.name
HAVING COUNT(DISTINCT t.event_id) > 1;

-- organizers who have managed more than three events.
SELECT 
    o.organizer_name
FROM
    organizers AS o
        JOIN
    events AS e ON o.organizer_id = e.organizer_id
GROUP BY o.organizer_id , o.organizer_name
HAVING COUNT(e.event_id) > 3;

-- 8. date and time functions.

SELECT 
    event_name,
    MONTHNAME(event_date) AS event_month,
    DATEDIFF(event_date, CURRENT_DATE()) AS days_remaining
FROM
    events;

SELECT 
    payment_id,
    DATE_FORMAT(payment_date, '%y-%m-%d %h:%i:%s') AS formatted_date
FROM
    payments;

-- 9. string functions.

SELECT 
    UPPER(organizer_name) AS organizer_name_in_uppercase
FROM
    organizers;

SELECT 
    TRIM(name) AS cleaned_name,
    COALESCE(email, 'not provided') AS email
FROM
    attendees;

-- 10. window functions.

with event_revenue as (
    select e.event_id, e.event_name,
           sum(case when p.payment_status = 'success' then p.amount_paid else 0 end) as revenue
    from events as e
    left join tickets as t on e.event_id = t.event_id
    left join payments as p on t.ticket_id = p.ticket_id
    group by e.event_id, e.event_name
)
select event_name, revenue,
       rank() over (order by revenue desc) as revenue_rank,
       sum(revenue) over (order by event_id) as running_revenue
from event_revenue;

select e.event_name, count(t.ticket_id) as registrations,
       sum(count(t.ticket_id)) over (order by e.event_id) as running_registrations
from events as e
left join tickets as t on e.event_id = t.event_id
group by e.event_id, e.event_name;

-- 11. case expressions.

SELECT 
    event_name,
    CASE
        WHEN available_seats < total_seats * 0.2 THEN 'high demand'
        WHEN available_seats BETWEEN total_seats * 0.2 AND total_seats * 0.5 THEN 'moderate demand'
        ELSE 'low demand'
    END AS demand_level
FROM
    events;

SELECT 
    payment_id,
    CASE
        WHEN payment_status = 'success' THEN 'successful'
        WHEN payment_status = 'failed' THEN 'failed'
        ELSE 'pending'
    END AS payment_label
FROM
    payments;
