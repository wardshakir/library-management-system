
CREATE DATABASE libraryDB;
USE libraryDB;

CREATE TABLE book (
    book_ID INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    genre VARCHAR(100),
    publisher VARCHAR(255),
    year_published INT
);

CREATE TABLE member (
    member_ID INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(255),
    membership_date DATE
);

CREATE TABLE staff (
    staff_ID INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    position VARCHAR(100)
);

CREATE TABLE loan (
    loan_ID INT PRIMARY KEY,
    member_ID INT,
    book_ID INT,
    staff_ID INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (member_ID) REFERENCES member(member_ID),
    FOREIGN KEY (book_ID) REFERENCES book(book_ID),
    FOREIGN KEY (staff_ID) REFERENCES staff(staff_ID)
);

CREATE TABLE studentMember (
    member_ID INT PRIMARY KEY,
    school_name VARCHAR(255),
    FOREIGN KEY (member_ID) REFERENCES member(member_ID)
);

CREATE TABLE facultyMember (
    member_ID INT PRIMARY KEY,
    department VARCHAR(255),
    FOREIGN KEY (member_ID) REFERENCES member(member_ID)
);

CREATE TABLE reservation (
    reservation_ID INT PRIMARY KEY,
    book_ID INT,
    member_ID INT,
    reservation_date DATE,
    FOREIGN KEY (book_ID) REFERENCES book(book_ID),
    FOREIGN KEY (member_ID) REFERENCES member(member_ID)
);

CREATE TABLE fine (
    fine_ID INT PRIMARY KEY,
    member_ID INT,
    amount DECIMAL(6,2),
    paid_status BOOLEAN,
    FOREIGN KEY (member_ID) REFERENCES member(member_ID)
);

INSERT INTO book (book_ID, title, author, genre, publisher, year_published) VALUES
(1, '1984', 'George Orwell', 'Dystopia', 'Secker & Warburg', 1949),
(2, 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 'J.B. Lippincott & Co.', 1960),
(3, 'Pride and Prejudice', 'Jane Austen', 'Romance', 'T. Egerton', 1813),
(4, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 'Charles Scribner''s Sons', 1925),
(5, 'Moby-Dick', 'Herman Melville', 'Adventure', 'Harper & Brothers', 1851),
(6, 'The Catcher in the Rye', 'J.D. Salinger', 'Coming-of-Age', 'Little, Brown and Company', 1951),
(7, 'Brave New World', 'Aldous Huxley', 'Science Fiction', 'Chatto & Windus', 1932),
(8, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 'George Allen & Unwin', 1937),
(9, 'Fahrenheit 451', 'Ray Bradbury', 'Dystopia', 'Ballantine Books', 1953),
(10, 'Crime and Punishment', 'Fyodor Dostoevsky', 'Philosophical Fiction', 'The Russian Messenger', 1866);

INSERT INTO member (member_ID, name, email, phone, membership_date) VALUES
(20003, 'Fahad Al-Otaibi', 'fahad.alotaibi@example.com', '0500000001', '2024-01-01'),
(20004, 'Noura Al-Qahtani', 'noura.qht@example.com', '0500000002', '2024-01-02'),
(20005, 'Salman Al-Dosari', 'salman.dosari@example.com', '0500000003', '2024-01-03'),
(20006, 'Hind Al-Shahrani', 'hind.shahrani@example.com', '0500000004', '2024-01-04');

INSERT INTO staff (staff_ID, name, email, position) VALUES
(1, 'Ms. Soha', 'soha@library.com', 'Librarian'),
(40003, 'Abdullah Al-Subaie', 'abdullah.subaie@example.com', 'Admin'),
(40004, 'Reem Al-Zahrani', 'reem.zahrani@example.com', 'Assistant Librarian'),
(40005, 'Mohammed Al-Juhani', 'mohammed.juhani@example.com', 'Support'),
(40006, 'Jawaher Al-Otaibi', 'jawaher.otaibi@example.com', 'Manager');

INSERT INTO fine (fine_ID, member_ID, amount, paid_status) VALUES
(60003, 20004, 10.00, FALSE),
(60004, 20005, 0.00, TRUE),
(60005, 20006, 2.50, FALSE);

INSERT INTO loan (loan_ID, member_ID, book_ID, staff_ID, loan_date, return_date) VALUES
(80001, 20003, 1, 1, '2025-05-01', '2025-05-15'),
(80002, 20004, 2, 40003, '2025-05-02', '2025-05-16'),
(80003, 20005, 3, 40004, '2025-05-05', '2025-05-20');

INSERT INTO reservation (reservation_ID, book_ID, member_ID, reservation_date) VALUES
(90001, 4, 20003, '2025-05-10'),
(90002, 5, 20004, '2025-05-11');

CREATE VIEW overdue_loans AS
SELECT 
    l.loan_ID,
    m.name AS member_name,
    b.title AS book_title,
    l.return_date
FROM loan l
JOIN member m ON l.member_ID = m.member_ID
JOIN book b ON l.book_ID = b.book_ID
WHERE l.return_date < CURDATE();

DELIMITER //
CREATE TRIGGER prevent_negative_fine
BEFORE INSERT ON fine
FOR EACH ROW
BEGIN
    IF NEW.amount < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Fine amount cannot be negative';
    END IF;
END;
//
DELIMITER ;

SET FOREIGN_KEY_CHECKS = 0;
UPDATE member SET member_ID = 20002 WHERE member_ID = 1;
SET FOREIGN_KEY_CHECKS = 1;
