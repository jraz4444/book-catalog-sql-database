-- ============================================================================
-- MSIT 630 Team E: Book Cataloging & Review Database
-- Complete SQL Script: Schema (DDL), Seed Data (DML), and Analytical Queries
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. CREATE TABLES (DDL)
-- ----------------------------------------------------------------------------

CREATE TABLE COUNTRY (
    CountryID   VARCHAR(8),
    CountryName VARCHAR(50)   NOT NULL UNIQUE,
    CapitalCity VARCHAR(20)   NOT NULL,
    Population  NUMERIC(10,0) CHECK (Population >= 0) NOT NULL,
    PRIMARY KEY (CountryID)
);

CREATE TABLE AUTHORS (
    AuthorID        VARCHAR(8),
    CountryID       VARCHAR(8)  NOT NULL,
    AuthorFirstName VARCHAR(50) NOT NULL,
    AuthorLastName  VARCHAR(50) NOT NULL,
    AuthorDOB       DATE,
    AuthorGender    CHAR(1)     CHECK (AuthorGender IN ('F', 'M', 'N')),
    PRIMARY KEY (AuthorID),
    FOREIGN KEY (CountryID) REFERENCES COUNTRY(CountryID)
);

CREATE TABLE BOOKS (
    BookID      VARCHAR(8),
    AuthorID    VARCHAR(8)   NOT NULL,
    Title       VARCHAR(100) NOT NULL,
    ReleaseYear NUMERIC(4,0) CHECK (ReleaseYear > 1000 AND ReleaseYear < 2100),
    Genre       VARCHAR(50),
    PRIMARY KEY (BookID),
    FOREIGN KEY (AuthorID) REFERENCES AUTHORS(AuthorID)
);

CREATE TABLE REVIEWS (
    ReviewID   VARCHAR(8),
    Email      VARCHAR(50)  NOT NULL,
    Rating     NUMERIC(1,0) CHECK (Rating BETWEEN 1 AND 5) NOT NULL,
    ReviewDate DATE         NOT NULL,
    PRIMARY KEY (ReviewID)
);

CREATE TABLE REQ_READING (
    BookID VARCHAR(8),
    ReqID  VARCHAR(8),
    PRIMARY KEY (BookID, ReqID),
    CHECK (ReqID <> BookID),
    FOREIGN KEY (BookID) REFERENCES BOOKS(BookID) ON DELETE CASCADE,
    FOREIGN KEY (ReqID)  REFERENCES BOOKS(BookID) ON DELETE CASCADE
);

CREATE TABLE BOOK_REV (
    BookID   VARCHAR(8),
    ReviewID VARCHAR(8),
    PRIMARY KEY (BookID, ReviewID),
    FOREIGN KEY (BookID)   REFERENCES BOOKS(BookID)     ON DELETE CASCADE,
    FOREIGN KEY (ReviewID) REFERENCES REVIEWS(ReviewID) ON DELETE CASCADE
);

-- ----------------------------------------------------------------------------
-- 2. RESET & INSERT SAMPLE DATA (DML)
-- ----------------------------------------------------------------------------

DELETE FROM REQ_READING;
DELETE FROM BOOK_REV;
DELETE FROM REVIEWS;
DELETE FROM BOOKS;
DELETE FROM AUTHORS;
DELETE FROM COUNTRY;

INSERT INTO COUNTRY VALUES
    ('CO0001', 'USA',       'Washington DC', 342600000),
    ('CO0002', 'Italy',     'Rome',           58900000),
    ('CO0003', 'Japan',     'Tokyo',         122300000),
    ('CO0004', 'Russia',    'Moscow',        143300000),
    ('CO0005', 'UK',        'London',         69500000),
    ('CO0006', 'Australia', 'Canberra',       28000000),
    ('CO0007', 'Belgium',   'Brussels',       11600000);

INSERT INTO REVIEWS VALUES
    ('RE0001', 'mikey123@gmail.com',     4, DATE '2020-02-25'),
    ('RE0002', 'gregh12@gmail.com',      5, DATE '2021-05-03'),
    ('RE0003', 'cleanjim@gmail.com',     3, DATE '2019-08-12'),
    ('RE0004', 'hughj3@hotmail.com',     1, DATE '2021-06-29'),
    ('RE0005', 'mikey123@gmail.com',     5, DATE '2020-04-01'),
    ('RE0006', 'mikey123@gmail.com',     5, DATE '2020-05-16'),
    ('RE0007', 'marymary@gmail.com',     2, DATE '2024-08-30'),
    ('RE0008', 'marymary@gmail.com',     4, DATE '2024-10-06'),
    ('RE0009', 'marymary@gmail.com',     1, DATE '2025-01-29'),
    ('RE0010', 'maxmason45@aol.com',     3, DATE '2026-08-23'),
    ('RE0011', 'seabiscuit00@gmail.com', 4, DATE '2026-03-15'),
    ('RE0012', 'crispkid90@gmail.com',   3, DATE '2026-03-16'),
    ('RE0013', 'bookjames@gmail.com',    5, DATE '2026-01-01'),
    ('RE0014', 'franjamin6@gmail.com',   5, DATE '2026-05-04'),
    ('RE0015', 'greenbean777@gmail.com', 4, DATE '2026-07-07'),
    ('RE0016', 'mcpickle@gmail.com',     5, DATE '2026-07-12'),
    ('RE0017', 'tankgirl40@hotmail.com', 3, DATE '2026-08-28'),
    ('RE0018', 'tankgirl40@hotmail.com', 4, DATE '2026-08-29'),
    ('RE0019', 'tankgirl40@hotmail.com', 5, DATE '2026-09-08'),
    ('RE0020', 'tankgirl40@hotmail.com', 5, DATE '2026-09-09');

INSERT INTO AUTHORS VALUES
    ('AU0001', 'CO0001', 'Pierce',     'Brown',     DATE '1988-01-28', 'M'),
    ('AU0002', 'CO0002', 'Ali',        'Hazelwood', DATE '1989-12-11', 'F'),
    ('AU0003', 'CO0003', 'Haruki',     'Murakami',  DATE '1949-01-12', 'M'),
    ('AU0004', 'CO0001', 'John',       'Steinbeck', DATE '1902-02-27', 'M'),
    ('AU0005', 'CO0004', 'Leo',        'Tolstoy',   DATE '1828-09-09', 'M'),
    ('AU0006', 'CO0005', 'Elizabeth',  'Gaskell',   DATE '1810-09-29', 'F'),
    ('AU0007', 'CO0005', 'J. R. R.',   'Tolkien',   DATE '1892-01-03', 'M'),
    ('AU0008', 'CO0005', 'Jane',       'Austen',    DATE '1775-12-16', 'F'),
    ('AU0009', 'CO0005', 'Agatha',     'Christie',  DATE '1890-09-15', 'F'),
    ('AU0010', 'CO0006', 'Markus',     'Zusak',     DATE '1975-06-23', 'M'),
    ('AU0011', 'CO0005', 'Mary',       'Shelley',   DATE '1797-08-30', 'F'),
    ('AU0012', 'CO0007', 'Jacqueline', 'Harpman',   DATE '1929-07-05', 'F');

INSERT INTO BOOKS VALUES
    ('BO0001', 'AU0001', 'Red Rising',                   2014, 'Sci-Fi'),
    ('BO0002', 'AU0001', 'Golden Son',                   2015, 'Sci-Fi'),
    ('BO0003', 'AU0001', 'Morning Star',                 2016, 'Sci-Fi'),
    ('BO0004', 'AU0002', 'The Love Hypothesis',          2021, 'Romance'),
    ('BO0005', 'AU0003', 'Wild Sheep Chase',             1982, 'Lit-Fic'),
    ('BO0006', 'AU0003', 'Dance Dance Dance',            1988, 'Lit-Fic'),
    ('BO0007', 'AU0004', 'Of Mice and Men',              1937, 'Lit-Fic'),
    ('BO0008', 'AU0005', 'War and Peace',                1869, 'War'),
    ('BO0009', 'AU0006', 'North and South',              1855, 'Romance'),
    ('BO0010', 'AU0007', 'The Hobbit',                   1937, 'Fantasy'),
    ('BO0011', 'AU0007', 'The Fellowship of the Ring',   1954, 'Fantasy'),
    ('BO0012', 'AU0007', 'The Two Towers',               1954, 'Fantasy'),
    ('BO0013', 'AU0007', 'The Return of the King',       1955, 'Fantasy'),
    ('BO0014', 'AU0008', 'Persuasion',                   1818, 'Romance'),
    ('BO0015', 'AU0009', 'Murder on the Orient Express', 1934, 'Mystery'),
    ('BO0016', 'AU0009', 'Death on the Nile',            1937, 'Mystery'),
    ('BO0017', 'AU0009', 'The Murder at the Vicarage',   1930, 'Mystery'),
    ('BO0018', 'AU0009', 'A Caribbean Mystery',          1964, 'Mystery'),
    ('BO0019', 'AU0010', 'The Book Thief',               2005, 'Lit-Fic'),
    ('BO0020', 'AU0011', 'Frankenstein',                 1818, 'Horror'),
    ('BO0021', 'AU0012', 'I Who Have Never Known Men',   1995, 'Sci-Fi');

INSERT INTO BOOK_REV VALUES
    ('BO0001', 'RE0001'), ('BO0002', 'RE0001'), ('BO0003', 'RE0001'),
    ('BO0004', 'RE0002'), ('BO0004', 'RE0003'), ('BO0004', 'RE0004'),
    ('BO0010', 'RE0005'), ('BO0011', 'RE0005'), ('BO0012', 'RE0005'),
    ('BO0013', 'RE0005'), ('BO0008', 'RE0006'), ('BO0008', 'RE0007'),
    ('BO0010', 'RE0008'), ('BO0011', 'RE0008'), ('BO0012', 'RE0008'),
    ('BO0013', 'RE0008'), ('BO0014', 'RE0009'), ('BO0015', 'RE0010'),
    ('BO0016', 'RE0011'), ('BO0017', 'RE0012'), ('BO0018', 'RE0013'),
    ('BO0019', 'RE0014'), ('BO0020', 'RE0015'), ('BO0021', 'RE0016'),
    ('BO0020', 'RE0017'), ('BO0021', 'RE0018'), ('BO0021', 'RE0019'),
    ('BO0017', 'RE0020');

INSERT INTO REQ_READING VALUES
    ('BO0002', 'BO0001'),
    ('BO0003', 'BO0001'),
    ('BO0003', 'BO0002'),
    ('BO0006', 'BO0005'),
    ('BO0011', 'BO0010'),
    ('BO0012', 'BO0010'),
    ('BO0012', 'BO0011'),
    ('BO0013', 'BO0010'),
    ('BO0013', 'BO0011'),
    ('BO0013', 'BO0012');

-- ----------------------------------------------------------------------------
-- 3. ANALYTICAL & RETRIEVAL QUERIES
-- ----------------------------------------------------------------------------

-- 3.1 Genre Order Query
SELECT Title, Genre
FROM BOOKS
ORDER BY Genre;

-- 3.2 Recent Release Query (released after 2000)
SELECT Title, ReleaseYear, Genre
FROM BOOKS
WHERE ReleaseYear > 2000
ORDER BY ReleaseYear;

-- 3.3 Authors-Books Association Query
SELECT AUTHORS.AuthorFirstName, AUTHORS.AuthorLastName, BOOKS.Title
FROM AUTHORS
JOIN BOOKS ON AUTHORS.AuthorID = BOOKS.AuthorID
ORDER BY AUTHORS.AuthorLastName;

-- 3.4 Authors-Country Association Query
SELECT AUTHORS.AuthorFirstName, AUTHORS.AuthorLastName, COUNTRY.CountryName
FROM AUTHORS
JOIN COUNTRY ON AUTHORS.CountryID = COUNTRY.CountryID;

-- 3.5 Average Release Year Query (Subquery + AVG)
SELECT Title, ReleaseYear
FROM BOOKS
WHERE ReleaseYear > (
    SELECT AVG(ReleaseYear)
    FROM BOOKS
);

-- 3.6 Grouped Author Count Query (GROUP BY + HAVING)
SELECT AuthorID, COUNT(*) AS NumberOfBooks
FROM BOOKS
GROUP BY AuthorID
HAVING COUNT(*) > 1;

-- 3.7 Standalone Novels / Series Starters Query (LEFT OUTER JOIN + IS NULL)
SELECT *
FROM BOOKS
LEFT OUTER JOIN REQ_READING
    ON BOOKS.BookID = REQ_READING.BookID
WHERE REQ_READING.ReqID IS NULL;

-- 3.8 Earliest Author Date of Birth Query (Subquery + MIN)
SELECT AuthorFirstName, AuthorLastName, AuthorDOB
FROM AUTHORS
WHERE AuthorDOB = (
    SELECT MIN(AuthorDOB) AS EarliestAuthorDOB
    FROM AUTHORS
);
