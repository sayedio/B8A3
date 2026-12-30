# EventHive Database

EventHive is a PostgreSQL data model for managing events and ticket bookings. It keeps track of event organizers, available seats, booking history, and ticket revenue.

## Data model

The database has three related tables: `users`, `events`, and `bookings`.
Every listed field is required. The model uses defaults where appropriate, and each table has an automatically populated `created_at` and `updated_at` timestamp. The `updated_at` value is refreshed whenever a row changes.

### Users

Stores account details for attendees and organizers.

| Field | Description |
| --- | --- |
| `id` | Primary key |
| `name` | User's name |
| `email` | Required and unique email address |
| `password` | Hashed password |
| `role` | `attendee` by default, or `organizer` |
| `created_at`, `updated_at` | Automatically maintained timestamps |

Both attendees and organizers can book tickets. An organizer can book only for an event organized by someone else.

### Events

Stores event details and seat availability.

| Field | Description |
| --- | --- |
| `id` | Primary key |
| `title` | Event title; titles do not have to be unique |
| `description` | Event description |
| `category` | Event category |
| `date` | Event date and time |
| `location` | Event location |
| `total_seats` | Total capacity; must be greater than zero |
| `available_seats` | Seats remaining; from zero to the total capacity |
| `price` | Price per ticket; zero or more, stored to two decimal places |
| `organizer_id` | Foreign key to the organizing user |
| `created_at`, `updated_at` | Automatically maintained timestamps |

An event starts with all its seats available and belongs to one organizer.

### Bookings

Stores each ticket booking, including cancelled bookings.

| Field | Description |
| --- | --- |
| `id` | Primary key |
| `event_id` | Foreign key to the event |
| `attendee_id` | Foreign key to the user who booked |
| `tickets_booked` | Number of tickets; at least one |
| `total_price` | Booking total calculated using the ticket price at booking time |
| `status` | `confirmed` by default, or `cancelled` |
| `created_at`, `updated_at` | Automatically maintained timestamps |

A booking belongs to one user and one event. A user can book the same event more than once. Confirmed bookings reserve seats; cancelling a booking restores its seats but keeps the booking in the history. Cancelled bookings are excluded from ticket sales and revenue.

## Relationships

| Relationship | Cardinality | Meaning |
| --- | --- | --- |
| User → Events | 1:N | A user can organize many events; each event has one organizer. |
| User → Bookings | 1:N | A user can make many bookings; each booking belongs to one user. |
| Event → Bookings | 1:N | An event can have many bookings; each booking is for one event. |

Bookings connect users and events, forming the many-to-many attendance relationship.

## SQL reports

The [queries.sql](queries.sql) file contains four reports. Their output columns are:

### Booking history

Shows every booking, including cancelled ones, with its attendee and event details. Results are ordered by booking ID, lowest first.

`booking_id`, `attendee_name`, `event_id`, `event_title`, `tickets_booked`, `total_price`, `status`

### Events without booking history

Lists events that have never had a booking. An event with only cancelled bookings still has booking history.

`event_id`, `title`, `category`

### Available tech events

Lists tech events that have at least one available seat and start on or after February 1, 2027 at 09:00 in Dhaka. The cutoff is fixed.

`event_id`, `title`, `available_seats`, `price`

### Ticket sales and revenue

Lists events with more than two confirmed bookings. Cancelled bookings are excluded. Results are ordered by revenue, highest first, then by event ID, lowest first.

`event_id`, `title`, `confirmed_bookings`, `tickets_sold`, `revenue`

## Project links

- [GitHub repository](https://github.com/sayedio/B8A3)
- [EventHive ERD on diagrams.net](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=B8A3.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1hCtxFr6o26_DNAdwNhpIwslYE2c1eBVj%26export%3Ddownload)
- [Viva videos](https://drive.google.com/drive/folders/1q8lWtrRU1LgJUX4km81zISPxWURfoysc?usp=sharing)

## Summary

EventHive connects users, events, and bookings to keep event capacity and booking history organized. The ERD shows how the records relate, while the SQL reports answer common questions about bookings, available events, and sales.
