-- query 1
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  event_id,
  e.title AS event_title,
  tickets_booked,
  total_price,
  status
FROM
  bookings AS b
  INNER JOIN events e ON b.event_id = e.id
  INNER JOIN users AS u ON b.attendee_id = u.id
ORDER BY
  booking_id ASC;



-- query 2

SELECT
  id AS event_id,
  title,
  category
FROM
  events
WHERE
  id NOT IN (
    SELECT DISTINCT
      event_id
    FROM
      bookings
  )
ORDER BY
  event_id ASC;



-- query 3

SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats >= 1
  AND date >= '2027-02-01 09:00:00+06'::timestamptz
ORDER BY
  date ASC,
  event_id ASC;



-- query 4

select e.id as event_id,title, count(*) as confirmed_bookings, (total_seats - available_seats) as tickets_sold, sum(total_price) as revenue 
from events as e 
join bookings as b
on e.id = b.event_id
where status = 'confirmed'
GROUP BY e.id
HAVING count(*) > 2
order by revenue desc, event_id asc;



