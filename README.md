# FoodOrderingSystem

Beginner-friendly Java web application using Jakarta Servlets, JSP, JDBC, MySQL, and Tomcat 10.

## Folder Structure

```text
FoodOrderingSystem/
|-- src/
|   |-- dao/
|   |-- model/
|   |-- servlet/
|   `-- util/
|-- webapp/
|   |-- index.jsp
|   |-- login.jsp
|   |-- register.jsp
|   |-- menu.jsp
|   |-- cart.jsp
|   |-- checkout.jsp
|   |-- admin.jsp
|   `-- WEB-INF/
|       |-- web.xml
|       |-- classes/
|       `-- lib/
|-- lib/
|   `-- mysql-connector.jar
|-- schema.sql
|-- build.ps1
`-- deploy.ps1
```

## Concepts Implemented

- Classes & Objects: `User`, `FoodItem`, `Order`
- Inheritance: `User -> Customer`, `User -> Admin`
- Abstract Class: `FoodItem`
- Interface: `Payment`
- Exception Handling: JDBC and servlet-level validation/error messages

## Database Setup

1. Start MySQL.
2. Run [schema.sql](/D:/FoodOrderingSystem/schema.sql) in MySQL client.
3. Default sample users:
   - Admin: `admin@food.com / admin123`
   - Customer: `john@food.com / john123`

## Environment Variables (Optional)

If not set, defaults are used.

- `DB_URL` default: `jdbc:mysql://localhost:3306/food_ordering_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`
- `DB_USER` default: `root`
- `DB_PASSWORD` default: empty
- `TOMCAT_HOME` or `CATALINA_HOME`: Tomcat 10 root folder

## Build and Deployment Steps

1. Place a **valid** MySQL connector jar in `lib/mysql-connector.jar`.
2. Compile project and generate classes:
   ```powershell
   .\build.ps1 -TomcatHome "C:\path\to\apache-tomcat-10.x"
   ```
3. Deploy the app folder to Tomcat webapps:
   ```powershell
   .\deploy.ps1 -TomcatHome "C:\path\to\apache-tomcat-10.x"
   ```
4. Start Tomcat:
   ```powershell
   .\start-tomcat.ps1 -TomcatHome "C:\path\to\apache-tomcat-10.x" -JavaHome "C:\Program Files\Java\jdk-21"
   ```
5. Open browser:
   - [http://localhost:8080/FoodOrderingSystem/](http://localhost:8080/FoodOrderingSystem/)

## Flow to Test

1. Register or login.
2. Open menu and add items to cart.
3. View cart.
4. Checkout and place order.
5. Login as admin to manage food items.
