# Book Cataloging & Review Relational Database

A normalized (3NF) relational database designed and implemented to manage a book cataloging and reader review platform. Originally built as a team project for **MSIT 630** using **Oracle APEX** and **MySQL**, with database modeling completed in **Lucidchart**.

## Key Skills Demonstrated
- **Database Design & Modeling:** Entity-Relationship (E-R) diagramming, 1NF/2NF/3NF normalization, recursive and many-to-many relationship resolution via associative tables.
- **Data Definition (DDL):** Primary/foreign keys, composite keys, `NOT NULL`, `UNIQUE`, `CHECK` constraints, and `ON DELETE CASCADE` referential actions.
- **Data Manipulation & Querying (DML/SQL):** Multi-table `INNER JOIN`s, `LEFT OUTER JOIN`s (NULL checking), subqueries, aggregate functions (`AVG`, `COUNT`, `MIN`), `GROUP BY`, `HAVING`, filtering, and sorting.

---

## Entity-Relationship Diagram

![E-R Diagram](er-diagram.png)

*Figure 1: E-R Diagram for the book cataloging database. Associative tables (`REQ_READING` and `BOOK_REV`) resolve many-to-many relationships.*

---

## Database Schema & Relationships

The database consists of six tables in **Third Normal Form (3NF)**:

| Table | Purpose | Primary Key | Foreign Keys |
| :--- | :--- | :--- | :--- |
| `COUNTRY` | Author countries of origin, capitals, and population | `CountryID` | — |
| `AUTHORS` | Author biographical details | `AuthorID` | `CountryID` → `COUNTRY` |
| `BOOKS` | Cataloged titles, release years, and genres | `BookID` | `AuthorID` → `AUTHORS` |
| `REVIEWS` | Reader review metadata, 1–5 ratings, and dates | `ReviewID` | — |
| `REQ_READING` | **Recursive associative table** for series reading order | `(BookID, ReqID)` | `BookID`, `ReqID` → `BOOKS` |
| `BOOK_REV` | **Associative table** linking books and reviews | `(BookID, ReviewID)` | `BookID` → `BOOKS`, `ReviewID` → `REVIEWS` |

### Normalization Summary
- **1NF:** Every table has a primary key, uniquely named atomic attributes of a single data type, and no repeating groups.
- **2NF:** Single-column PK tables satisfy 2NF automatically; composite PK associative tables (`REQ_READING`, `BOOK_REV`) contain no non-key attributes, eliminating partial dependencies.
- **3NF:** Every non-key attribute depends solely on its table's primary key with no transitive dependencies.

---

## How to Run the Script

All DDL, DML (sample data), and analytical queries are combined in [`database.sql`](database.sql):
1. **Create Tables (DDL):** Builds all six tables and their integrity constraints.
2. **Seed Data (DML):** Clears existing rows and inserts 7 countries, 12 authors, 21 books, 20 reviews, 28 book-review links, and 10 prerequisite reading links.
3. **Analytical Queries:** Runs the 8 featured queries against the dataset.

*Note: Scripts were authored for Oracle APEX and tested in MySQL.*

---

## Featured Queries
1. **Genre Order** — Catalog sorted by genre.
2. **Recent Releases** — Titles released after 2000.
3. **Authors–Books Association** — `JOIN` linking authors to their titles.
4. **Authors–Country Association** — `JOIN` linking authors to their country of origin.
5. **Above-Average Release Year** — Subquery with `AVG()` for dynamic date filtering.
6. **Prolific Authors** — `GROUP BY`, `COUNT(*)`, and `HAVING` for multi-book authors.
7. **Standalone Novels / Series Starters** — `LEFT OUTER JOIN` checking `ReqID IS NULL`.
8. **Earliest Author DOB** — Subquery using `MIN()` to find the oldest author.

---

## Contributors
Team E — Cameron Jones, Erik Krohnstad, Spencer Lichstrahl, Jonathan Raz
