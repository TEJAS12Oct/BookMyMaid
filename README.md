<h1 align="center">BookMyMaid</h1>
<p align="center">
<img height="300" width="300" src="UI%20DIAGRAM%20%26%20DATABASE%20SCHEMA/UI_wireframe/1.jpg">
</p>

BookMyMaid is a web application where homeowners book domestic help online and
maids get jobs assigned directly, without a middleman. Users pick a service,
choose a verified maid and a time slot, and can review the maid after the work.

Built as a CDAC course project with Spring Boot, React and MySQL.

## Features

- Sign up and login for users, maids and admin
- Services with base charges (admin manages services)
- Maid profiles with experience, city and monthly charges
- Booking with start/end date and time slot, plus booking history
- Maid reviews and ratings
- Admin dashboard for users, maids, services and bookings

## Project structure

```
BookMyMaid/
  BookMyMaid/          Spring Boot backend (Maven): controllers, entities, repositories
  react pages/         React frontend (Create React App)
  Database/            MySQL dump with schema and synthetic sample data
Report & PPT/          Project report, presentation and UI screenshots
Summary Features, UseCase And SRS/   Problem statement, summary, SRS, use case and flow diagrams
UI DIAGRAM & DATABASE SCHEMA/        Wireframes, table descriptions, rough work
UserInterface/         Static HTML templates used while designing the UI
TopicDiscussion/       Project topic options discussed by the team
```

## Backend

REST controllers in `Study.BookMyMaid.Controller`:

| Controller | Handles |
|---|---|
| `User_Controller` | User sign up, login, profile |
| `Maid_Controller` | Maid sign up, login, profile, search |
| `Services_Controller` | Services and charges |
| `Booking_Info_Controller` | Bookings |
| `Maid_Review_Controller` | Reviews and ratings |

## Run locally

Requirements: Java 17+, Maven, Node.js, MySQL 8.

1. Create the database and load the sample data:
   ```bash
   mysql -u root -p -e "CREATE DATABASE cdacprojectbookmymaid"
   mysql -u root -p cdacprojectbookmymaid < BookMyMaid/Database/cdacprojectbookmymaid.sql
   ```
2. Start the backend with your own database settings:
   ```bash
   cd BookMyMaid/BookMyMaid
   export DB_USERNAME=root
   export DB_PASSWORD='your-mysql-password'
   # optional: export DB_URL=jdbc:mysql://localhost:3306/cdacprojectbookmymaid
   ./mvnw spring-boot:run
   ```
3. Start the frontend:
   ```bash
   cd "BookMyMaid/react pages/BookMyMaid"
   npm install
   npm start
   ```
   The app opens on `http://localhost:3000`.

## Technology

Java, Spring Boot (Web, Data JPA, DevTools), MySQL, React, React Router,
React Bootstrap, HTML, CSS, JavaScript.

## Notes

- All people, phone numbers, emails and ID numbers in the sample data and UI
  are synthetic.
- This is a learning project. Passwords are stored in plain text and the admin
  login is checked in the browser, so do not use it with real data as is.
