STOCKY BACKEND

Stocky is a Spring Boot + MySQL backend for rewarding users with stock shares and tracking their portfolio.

FEATURES
- Create users
- Reward a user with stock shares
- View today's rewarded stocks
- View historical INR value of shares
- View portfolio stats and current value

TECH STACK
- Java 17
- Spring Boot 3.x
- Spring Data JPA / Hibernate
- MySQL
- Maven

PROJECT STRUCTURE
src/
  main/java/com/example/stocky
    controller/       - REST controllers
    dto/              - DTOs for requests/responses
    entity/           - JPA entities
    repository/       - Spring Data JPA repositories
    service/          - Business logic
  main/resources
    application.properties

SETUP
1. Clone the repository:
   git clone https://github.com/yourusername/stocky.git
   cd stocky

2. Configure MySQL in src/main/resources/application.properties:
   spring.datasource.url=jdbc:mysql://localhost:3306/stocky?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
   spring.datasource.username=root
   spring.datasource.password=yourpassword
   spring.jpa.hibernate.ddl-auto=update
   spring.jpa.show-sql=true

3. Build & run:
   mvn spring-boot:run

4. Spring Boot will start on http://localhost:8080.

REST API ENDPOINTS
Method   Endpoint                        Description
POST     /api/users                      Create user
GET      /api/users                      List all users
POST     /api/reward                     Reward user with shares
GET      /api/today-stocks/{userId}      Today's rewarded stocks
GET      /api/historical-inr/{userId}    Historical INR values
GET      /api/stats/{userId}             Portfolio stats
GET      /api/portfolio/{userId}         Current portfolio

DATABASE
Hibernate will auto-create tables.
If you want to create manually:
CREATE DATABASE stocky;

CONTRIBUTING
Pull requests welcome!

LICENSE
MIT
