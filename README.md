# Mini E-Commerce — JEE Project

A full-stack e-commerce web application built with Java EE (Servlets + JSP), 
JSTL, MySQL, and deployed on Apache Tomcat. Built as a learning project to 
practice core JEE concepts: MVC architecture, session management, DAO pattern, 
authentication, and role-based access control.

## Features

**Customers**
- Register / login with validated email and strong password requirements
- Browse products by category or search by keyword
- View product details
- Session-based shopping cart (add, update, remove items)
- Checkout with Cash on Delivery
- View order history and order details

**Admins**
- Manage products (create, edit, delete)
- Manage categories (create, delete)
- View all customer orders
- Update order status (Pending → Shipped → Delivered)

**Security**
- Passwords hashed with salted SHA-256 (never stored in plain text)
- Role-based access control via servlet filters (`AuthFilter`, `AdminFilter`)
- Server-side input validation for email format and password strength

## Tech Stack

- Java EE (Servlets, JSP, JSTL)
- MySQL
- Apache Tomcat 9
- HTML / CSS (no framework, custom styling)

## Architecture

MVC-style structure:
- `model` — data classes (User, Product, Category, Order, etc.)
- `dao` — database access layer (JDBC, prepared statements)
- `controller` — servlets handling HTTP requests
- `filter` — access control (authentication, admin restriction)
- `util` — password hashing, validation helpers, DB connection
- `WEB-INF/views` — JSP views

## Setup

1. Clone the repository
2. Create the MySQL database using the SQL script in `/database/schema.sql`
3. Copy `db.properties.example` to `db.properties` and fill in your MySQL credentials
4. Import the project into Eclipse as a Dynamic Web Project
5. Add MySQL Connector/J and JSTL jars to `WEB-INF/lib`
6. Deploy to Tomcat 9
7. To create an admin account, run `SeedAdmin.java` once (see comments in the file)

## Screenshots

### Homepage
![Homepage](screenshots/home.png)

### Login
![Login](screenshots/login.png)

### Register
![Register](screenshots/register.png)

### Product Detail
![Product Detail](screenshots/product_detail_page.png)

### Shopping Cart
![Cart](screenshots/cart.png)

### Checkout
![Checkout](screenshots/checkout.png)

### Client View
![Client View](screenshots/client_view.png)

### Admin Dashboard
![Admin View](screenshots/admin_view.png)
