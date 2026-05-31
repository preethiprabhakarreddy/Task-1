SQL Developer Internship - Task 1

 Database Setup and Schema Design

 Objective

The objective of this task was to design and implement a database schema for a Library Management System. The task involved identifying entities, defining relationships, creating tables, and generating an ER Diagram using MySQL Workbench.

 Domain Chosen

Library Management System

 Tools Used

* MySQL Workbench
* GitHub

Database Tables

Categories

Stores different categories of books available in the library.

* category_id (Primary Key)
* category_name

 Books

Stores information about books.

* book_id (Primary Key)
* title
* isbn
* publication_year
* category_id (Foreign Key)

Students

Stores information about library users/students.

* student_id (Primary Key)
* student_name
* email

IssuedBooks

Stores records of books issued to students.

* issue_id (Primary Key)
* student_id (Foreign Key)
* book_id (Foreign Key)
* issue_date
* due_date

Relationships

* One Category can contain many Books.
* One Book belongs to one Category.
* One Student can be issued multiple Books.
* One Book can be issued multiple times.

 ER Diagram

The ER Diagram illustrates the relationships between Categories, Books, Students, and IssuedBooks tables using primary and foreign keys.

Files Included

* library_schema.sql
* sample_data.sql
* library_ERD.png
* README.md
Sample Dataset

Sample records were added to demonstrate how data can be inserted into the tables and how relationships are maintained using foreign keys.

Key Concepts Covered

* Database Design
* DDL Commands
* Primary Keys
* Foreign Keys
* One-to-Many Relationships
* ER Diagram Creation
* Database Normalization

Outcome

Successfully designed a Library Management System database with proper table relationships and constraints. The schema ensures organized data storage and minimizes redundancy through normalization principles.
