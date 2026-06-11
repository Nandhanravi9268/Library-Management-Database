CREATE TABLE books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    isbn             VARCHAR(13)  UNIQUE NOT NULL,
    title            VARCHAR(255) NOT NULL,
    author           VARCHAR(150) NOT NULL,
    genre            VARCHAR(60),
    copies_total     SMALLINT     NOT NULL DEFAULT 1,
    copies_available SMALLINT     NOT NULL DEFAULT 1,
    published_year   YEAR,
    shelf_location   VARCHAR(20)
);

CREATE TABLE members (
    member_id       INT AUTO_INCREMENT PRIMARY KEY,
    full_name       VARCHAR(120) NOT NULL,
    email           VARCHAR(180) UNIQUE NOT NULL,
    phone           VARCHAR(20),
    membership_type ENUM('basic','premium') NOT NULL DEFAULT 'basic',
    joined_date     DATE NOT NULL,
    expiry_date     DATE NOT NULL
);

CREATE TABLE loans (
    loan_id     INT AUTO_INCREMENT PRIMARY KEY,
    member_id   INT NOT NULL,
    book_id     INT NOT NULL,
    loan_date   DATE NOT NULL,
    due_date    DATE NOT NULL,
    return_date DATE,
    fine_amount DECIMAL(6,2) NOT NULL DEFAULT 0.00,
    status      ENUM('active','returned','overdue') NOT NULL DEFAULT 'active',
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id)   REFERENCES books(book_id)
);

INSERT INTO books (isbn, title, author, genre, copies_total, copies_available, published_year, shelf_location)
VALUES
('9780141036144', '1984', 'George Orwell', 'Dystopian', 3, 2, 1949, 'A1'),
('9780061996512', 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 2, 2, 1960, 'B3'),
('9780743273565', 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 4, 3, 1925, 'C2');

INSERT INTO members (full_name, email, phone, membership_type, joined_date, expiry_date)
VALUES
('Alice Johnson', 'alice@email.com', '555-1001', 'premium', '2024-01-10', '2025-01-10'),
('Bob Smith', 'bob@email.com', '555-1002', 'basic', '2024-03-15', '2025-03-15');

INSERT INTO loans (member_id, book_id, loan_date, due_date, status)
VALUES
(1, 1, '2024-06-01', '2024-06-15', 'returned'),
(2, 2, '2024-06-05', '2024-06-19', 'active'),
(1, 3, '2024-05-20', '2024-06-03', 'overdue');