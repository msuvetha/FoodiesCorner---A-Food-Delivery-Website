# Foodies Corner

**A full-stack food delivery web application built with Java Servlets, JSP and MySQL.**

Customers can discover restaurants, filter by cuisine, explore menus, build a cart, check out and place orders. The project follows a layered MVC architecture with the DAO pattern, stores passwords with BCrypt, uses prepared statements for every database query, and has a responsive dark / light interface.

Designed and developed by **Suvetha**.

## Features
- **Customer accounts** - registration, sign-in, profile view and edit
- **Restaurant discovery** - listing with cuisine filter buttons and live search
- **Menus** - a dedicated menu page for every restaurant
- **Shopping cart** - session-based cart with add, quantity update and remove
- **Checkout** - delivery address, delivery instructions and payment-method selection
- **Orders** - orders and order items saved to the database, with a confirmation page
- **Interface** - responsive layout, dark and light mode that is remembered on every page, smooth animations
- **Home page** - rotating food showcase and offer banners that open deal popups
- **Live delivery-time estimate** - recalculated at checkout (details below)

## Live delivery-time estimate
The checkout page asks the server for a fresh estimate when the address changes and again every minute.

    total time = preparation + restaurant rush + rider pickup + travel

- **Preparation** grows with the number of items in the cart
- **Restaurant rush** counts the restaurant's pending orders from the last 30 minutes (read from the database)
- **Rider pickup** is a fixed handling time
- **Travel** uses the real road distance and route time between the restaurant and the customer (OpenStreetMap services), adjusted for peak-hour traffic

If the map service cannot be reached, the estimate falls back to the delivery time stored for the restaurant.
## Tech stack
| Layer | Technologies |
|---|---|
| Frontend | HTML5, CSS3 (variables, grid, flexbox, animations), JavaScript (ES6), JSP |
| Backend | Java, Jakarta Servlets, JSP, JDBC, servlet filters |
| Database | MySQL |
| Server | Apache Tomcat |
| Security | jBCrypt, prepared statements |
| Tools | Eclipse IDE, Git, GitHub |
| External services | OpenStreetMap Nominatim and OSRM (road distance) |

## Architecture
The application is split into layers so that each part has one job and is easy to change.

    Browser  -->  Servlet (controller)  -->  DAO (data access)  -->  MySQL
                      |
                      +-->  JSP (view)  -->  Browser

- **Model** - plain Java classes that represent the data (Restaurant, Menu, User, Cart, Order)
- **DAO and DAOImpl** - interfaces and JDBC classes that hold all the SQL, so servlets never touch the database directly
- **Servlets** - controllers that receive the request, call the DAO and forward to a JSP
- **JSP** - views that display the data

Project structure:

    src/main/java/com/food
    |-- model         Restaurant, Menu, User, Cart, CartItem, Order, OrderItem
    |-- DAO           interfaces: what the data layer can do
    |-- DAOImpl       JDBC implementations of the DAO interfaces
    |-- DB            database connection
    |-- servlet       controllers: login, register, restaurant, menu, checkout, profile
    |-- cartServlet   cart and place-order controllers
    |-- util          DeliveryEstimator (live delivery-time logic)
    |-- filter        ThemeFilter (dark / light mode on every page)
    src/main/webapp     JSP and HTML pages, css, js, images

Database: Main tables: User, Restaurant, Menu, Order, OrderItem.

## Security
- Passwords are hashed with BCrypt (cost factor 12) and are never stored in plain text
- Every database query uses prepared statements, which protects against SQL injection
- Order totals are calculated on the server from the session cart, so prices cannot be changed from the browser
- Database credentials in this repository are placeholders - set your own before running

## Getting started
**Prerequisites:** JDK 17 or newer, Apache Tomcat 10 or newer, MySQL 8, Eclipse IDE for Enterprise Java Developers.

1. Clone the repository

        git clone https://github.com/msuvetha/FoodiesCorner---A-Food-Delivery-Website.git

2. Create a MySQL database named `foodiescorner` and its tables
3. Put your MySQL username and password in `DBConnection.java`, `MenuDAOImpl.java` and `UserDAOImpl.java` (replace `YOUR_MYSQL_PASSWORD`)
4. Import the project into Eclipse as an existing project, add it to a Tomcat server and start the server
5. Open `http://localhost:8080/FoodiesCorner/home`

## Roadmap
- Online payment gateway integration (the payment method is recorded at checkout today)
- Order status tracking
- Admin and restaurant dashboard with role-based access
- Ratings and reviews
- Email and SMS order notifications
- Automated tests and Docker deployment

## Author
**Suvetha** - [github.com/msuvetha](https://github.com/msuvetha)

## License
Released under the MIT License. See the [LICENSE](LICENSE) file.