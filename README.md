# Online Movie Booking System

A web application for booking movie tickets, built with Java and Spring Boot. Customers find movies and book seats.
Admins manage the movies, show times and prices.

This was a team project during the Infosys Springboard internship in 2024. The team is listed in the
[project presentation](docs/presentation.pdf).

| Book tickets | Booking confirmation |
|---|---|
| ![Booking page](docs/images/booking.png) | ![Confirmation page](docs/images/confirmation.png) |

## Features

**Customers**

- Register and log in
- See all movies, or only the movies in one language
- Choose a show time, a seat type (Royal or Premier) and the number of seats
- Get a confirmation with a transaction ID and the total amount
- See bookings and cancel a ticket

**Admins**

- Add, update and delete movies
- Add, update and delete show times, each with its own price
- Set the number of Royal and Premier seats for each show
- Royal seats are priced 25% above Premier seats when a show time is added

A booking is refused when there are not enough seats left.

## Built with

| Part | Technology |
|---|---|
| Language | Java 17 |
| Backend | Spring Boot 3, Spring Security, Spring Data JPA |
| Database | MySQL 8 |
| Pages | JSP, CSS, JavaScript, Bootstrap |
| Build | Maven |

## Run it

You need Java 17 or newer and MySQL 8.

1. Create an empty database in MySQL:

   ```sql
   CREATE DATABASE moviedb;
   ```

2. In PowerShell, set your own MySQL login and start the app:

   ```powershell
   git clone https://github.com/ANAYA3104/MovieSystem1.git
   cd MovieSystem1
   $env:SPRING_DATASOURCE_USERNAME="root"
   $env:SPRING_DATASOURCE_PASSWORD="your-mysql-password"
   .\mvnw.cmd spring-boot:run
   ```

3. Open http://localhost:9696/loginpage and choose **Register for new User**.
4. Register one Admin and one Customer. As the admin, add a show time first and then a movie. Then log in as the customer and book it.

The tables are created automatically on the first start.

## Code structure

```
src/main/java/com/infosys/movieSystem
├── bean         database entities: Movie, ShowTime, MovieShow, TicketBooking, MovieUser
├── config       login and password settings
├── controller   handles the page requests
├── dao          reads and writes the database
└── service      user login and price calculation
src/main/webapp/WEB-INF/jsp   the pages
```

## Known limits

This is a learning project, so some things are not ready for real use:

- The role of the last person who logged in is shared, so the app works correctly for one user at a time.
- Anyone can choose the Admin role when registering.
- Cancelling a ticket does not free its seats.
- There is no online payment.

## License

[MIT](LICENSE)
