# Online Clothing Store — Catalog Microservice

This project is a comprehensive full-stack solution for an online clothing store catalog, built with a microservice architecture. It features a responsive React frontend, a scalable Spring Boot backend, and a centralized MySQL database.

## 🚀 Features

- **Dynamic Product Catalog:** View a full list of products with detailed information.
- **Advanced Management:** Full CRUD operations (Create, Read, Update, Delete) for inventory management.
- **Search & Filtering:** Real-time search by name, filtering by category, brand, size, color, and price range.
- **Smart Sorting:** Sort items by price.
- **Microservice Registry:** Service discovery using Netflix Eureka for high availability.

---

## 📸 Screenshots

| Catalog View                             | Filters and Sorting                                            | Creating Product                                          | Product Detail Page                                            | Updating Product                                        | Deleting Product                                         |
| :--------------------------------------- | :------------------------------------------------------------- | --------------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------------------- | -------------------------------------------------------- |
| ![Catalog](screenshots/01_main_page.png) | ![Filters and Sorting](screenshots/02_filters_and_sorting.png) | ![Creating Product ](screenshots/03_creating_product.png) | ![Product Detail Page](screenshots/04_product_detail_page.png) | ![pdating Product](screenshots/05_updating_product.png) | ![Deleting Product](screenshots/06_deleting_product.png) |

---

## 🛠 Tech Stack

### Frontend

- **Core:** React & TypeScript (Static typing & component-based UI).
- **Routing & API:** `react-router-dom` for SPA navigation & `Axios` for HTTP requests.
- **Styling:** Tailwind CSS (Utility-first responsive design).
- **Forms & Notifications:** `react-hook-form` for validation & `Sonner` for toast notifications.

### Backend (Microservices)

- **Language:** Java (Enterprise-grade stability).
- **Framework:** Spring Boot & Spring Cloud Netflix (Eureka for Service Discovery).
- **API Gateway:** Centralized routing through a Gateway service to the Catalog service.
- **Persistence:** Spring Data JPA with MySQL (InnoDB) for efficient data abstraction and management.

### Database

- **Relational Model:** Centralized MySQL database managing structured data for products and attributes.

---

## 🏗 System Architecture

The system follows a **Service-Oriented Architecture (SOA)**:

1.  **Gateway Service:** Acts as the entry point, routing requests from the React client to internal services.
2.  **Eureka Server:** Provides service registration and discovery, allowing components to find each other automatically.
3.  **Catalog Service:** Handles business logic, interacts with the MySQL DB via JPA, and registers itself in Eureka.

---

## ⚙️ Installation & Setup

1.  **Database:** Import the SQL schema into your MySQL instance.
2.  **Eureka Server:** Navigate to `java_project/Cloth-shop/eureka-service` and run:
    ```bash
    ./mvnw spring-boot:run
    ```
    Navigate to `java_project/Cloth-shop/gateway-service` and run:
    ```bash
    ./mvnw spring-boot:run
    ```
3.  **Backend:** Navigate to `java_project/Cloth-shop/catalog-service` and run:
    ```bash
    ./mvnw spring-boot:run
    ```
4.  **Frontend:** Navigate to the `/frontend-cloth-shop` folder and run:

    ```bash
    npm install
    npm start
    ```

    Open http://localhost:5173 with your browser to see the result.
