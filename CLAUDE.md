# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Maven-based Java Web warehouse management system packaged as a WAR (`java-stock`). It uses a classic MVC structure:

- **Servlets** in `org.example.javastock.servlet` are controllers and are mapped with `@WebServlet` annotations.
- **JSP pages** under `src/main/webapp` and `src/main/webapp/WEB-INF/jsp` are the views.
- **JavaBeans** in `org.example.javastock.model` represent domain data.
- **DAO interfaces and implementations** in `org.example.javastock.dao` access MySQL via JDBC.
- **`DBUtil`** loads `src/main/resources/db.properties` and provides raw JDBC connections.

The app targets the `javax.servlet` APIs and is intended for Tomcat 9.x. Do not switch to `jakarta.servlet` unless the deployment container is upgraded to Tomcat 10+.

## Common Commands

Use the Maven wrapper from the repository root.

```bash
# Compile and package the WAR
./mvnw package

# Package without running tests
./mvnw package -DskipTests

# Compile only
./mvnw compile

# Run tests
./mvnw test

# Run one test class
./mvnw -Dtest=ClassNameTest test

# Run one test method
./mvnw -Dtest=ClassNameTest#methodName test

# Clean build outputs
./mvnw clean
```

There is no configured lint/format plugin in `pom.xml`.

The built WAR is generated at:

```text
target/java-stock-1.0-SNAPSHOT.war
```

## Database Setup

The database schema and seed data are in:

```text
stock_management.sql
```

It creates the `stock_management` database and these tables:

- `user`
- `category`
- `product`
- `stock_record`

Default seeded login:

```text
admin / admin123
```

Database connection settings are in:

```text
src/main/resources/db.properties
```

Current defaults assume MySQL on localhost with user `root` and password `123456`.

## Architecture Notes

### Request Flow

`LoginFilter` is mapped to `/*` and blocks access unless `session.loginUser` exists. It allows `/login.jsp`, `/login`, and static resources under `/css/`, `/js/`, and `/images/`.

After login, business pages are reached through controller Servlets:

- `/category` handles category list/add/edit/delete.
- `/product` handles product list/search/add/edit/delete.
- `/stock` handles stock record list, stock-in, and stock-out.
- `/login` handles login and logout.

Most Servlet actions are controlled by the `action` request parameter, for example `product?action=list` or `stock?action=in`.

### Views

JSPs under `WEB-INF/jsp` are not accessed directly; Servlets forward to them. `login.jsp` and `index.jsp` live at the webapp root.

The shared sidebar is:

```text
src/main/webapp/WEB-INF/jsp/common/sidebar.jsp
```

JSPs use the Tomcat 9 / JSTL 1.2 core taglib URI:

```jsp
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
```

### Data Access

DAO implementations use `DBUtil.getConnection()` and manually close `Connection`, `PreparedStatement`, and `ResultSet` in `finally` blocks. SQL is written directly in each DAO implementation.

Product list queries join `product` with `category` to populate `Product.categoryName`. Stock record list queries join `stock_record` with `product` to populate `StockRecord.productName`.

### Stock Updates

Stock operations are implemented in `StockServlet`:

1. Load the product and current stock.
2. Compute stock change (`type == 1` for stock-in, `type == 2` for stock-out).
3. Prevent negative stock in the Servlet.
4. Call `ProductDAO.updateStock(productId, changeQuantity)`.
5. Insert a `StockRecord` when the stock update succeeds.

`ProductDAOImpl.updateStock` also guards against negative stock in SQL with `stock + ? >= 0`.

## Important Files

- `pom.xml` — Maven WAR project, Java 8 source/target, javax Servlet/JSP/JSTL, MySQL Connector/J.
- `stock_management.sql` — schema and seed data.
- `src/main/resources/db.properties` — JDBC connection config.
- `src/main/java/org/example/javastock/util/DBUtil.java` — JDBC utility.
- `src/main/java/org/example/javastock/filter/LoginFilter.java` — session-based access control.
- `src/main/webapp/css/style.css` — shared styling.
- `src/main/webapp/js/validate.js` — client-side form validation.
