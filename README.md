# Lab Assignments - SMT (ASP.NET Core)

This repository contains two lab projects by **Muhammad Haseeb**:

---

## Lab 9 - Product Management System (ASP.NET Core MVC)

A simple **Product Management System** built for Lab 9 (SMT-080). The application performs full **CRUD** (Create, Read, Update, Delete) operations on a `products` table stored in **SQL Server**, using **ASP.NET Core MVC** with Razor views and **Bootstrap 5**.

Data access is implemented with **ADO.NET** (`Microsoft.Data.SqlClient`) inside a dedicated repository class. All queries are parameterized, and POST actions are protected with anti-forgery tokens.

### Features

- List all products with image preview, price, quantity, and status
- Add a new product with server-side validation
- Edit an existing product
- Delete a product with a confirmation page
- Success notifications after each operation (`TempData`)
- Responsive Bootstrap 5 UI with validation scripts
- Secure, parameterized SQL queries to prevent SQL injection

### Tech Stack

| Layer          | Technology                                        |
| -------------- | ------------------------------------------------- |
| Framework      | ASP.NET Core MVC (.NET 8)                         |
| Language       | C#                                                |
| Database       | SQL Server / LocalDB                              |
| Data Access    | ADO.NET (`Microsoft.Data.SqlClient` 7.1.1)        |
| Front End      | Razor views, Bootstrap 5, jQuery Validation       |
| IDE            | Visual Studio 2022 (project runs with `dotnet`)   |

### Project Structure

```
Lab-09-SMT-080/
├── Lab9/
│   ├── Controllers/
│   │   ├── HomeController.cs          # Home and Privacy pages
│   │   └── ProductsController.cs      # CRUD actions for products
│   ├── Data/
│   │   └── ProductRepository.cs       # ADO.NET data access (CRUD)
│   ├── Models/
│   │   └── Product.cs                 # Product entity + validation rules
│   ├── Views/
│   │   ├── Products/                  # Index, Create, Edit, Delete
│   │   └── Shared/                    # Layout and partial views
│   ├── wwwroot/                       # CSS, JS, Bootstrap, jQuery
│   ├── Program.cs                     # App startup and DI registration
│   ├── appsettings.json               # Connection string
│   └── pms_mvc_example.csproj         # Project file (.NET 8)
├── sql_script.txt                     # Lab notes and database table script
├── .gitignore
└── README.md
```

### Database Setup

1. Create the `pmsdb` database in SQL Server LocalDB (skip if it already exists):

   ```sql
   CREATE DATABASE pmsdb;
   ```

2. Create the `products` table:

   ```sql
   CREATE TABLE [dbo].[products] (
       [Id]          INT           IDENTITY (1, 1) NOT NULL,
       [Title]       VARCHAR (50)  NOT NULL,
       [description] VARCHAR (50)  NOT NULL,
       [image]       VARCHAR (255) NOT NULL,
       [price]       INT           NOT NULL,
       [quantity]    INT           NOT NULL,
       [status]      VARCHAR (150) NOT NULL,
       PRIMARY KEY CLUSTERED ([Id] ASC)
   );
   ```

### Routes

| Method | Route                    | Description               |
| ------ | ------------------------ | ------------------------- |
| GET    | `/Products`              | List all products         |
| GET    | `/Products/Create`       | Show create form          |
| POST   | `/Products/Create`       | Save new product          |
| GET    | `/Products/Edit/{id}`    | Show edit form            |
| POST   | `/Products/Edit/{id}`    | Save product changes      |
| GET    | `/Products/Delete/{id}`  | Show delete confirmation  |
| POST   | `/Products/Delete/{id}`  | Delete the product        |

### Author

**Muhammad Haseeb** — Lab 9, SMT-080, ASP.NET Core MVC.

---

## Lab8_repo_design_SMT

Product Management System built with **ASP.NET Core Razor Pages** implementing the **Repository Design Pattern** and ADO.NET (`Microsoft.Data.SqlClient`) connecting to SQL Server LocalDB (`BMS_DB`).

### Features
- **Repository Pattern**: Clean separation of data access logic in `ProductRepository`.
- **Image Handling**: File validation and storage via `ProductImageService`.
- **Full CRUD Operations**:
  - Add new products with title, description, image, price, quantity, and status.
  - View all products in a responsive tabular view.
  - View full product details.
  - Edit existing products with optional image replacement.
  - Delete products with automatic cleanup of associated uploaded image files.
- **Robust Validation**: Server-side and client-side validation for required fields, numeric constraints, and file types/sizes.
- **Resilient Error Handling**: Graceful error handling preventing unhandled application crashes.

### Technologies Used
- ASP.NET Core
- Razor Pages
- ADO.NET (`Microsoft.Data.SqlClient`)
- Microsoft SQL Server LocalDB
- Bootstrap 5

### Author

**Muhammad Haseeb** — Lab 8 Repository Design, SMT.
