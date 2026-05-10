CREATE TABLE BOOK (
    Book_id char(20) PRIMARY KEY,
    Title varchar2(35) NOT NULL,
    PublisherName varchar2(35)
);

CREATE TABLE BOOK_AUTHORS (
    Book_id char(20) NOT NULL,
    Author_name varchar2(35) PRIMARY KEY
);

CREATE TABLE PUBLISHER (
    Name varchar2(35) PRIMARY KEY,
    Address varchar2(45), 
    Phone int
);

CREATE TABLE BOOK_COPIES (
    Book_id char(20) NOT NULL,
    Branch_id char(20) NOT NULL,
    No_of_copies int
);

CREATE TABLE BOOK_LOANS (
    Book_id char(20) NOT NULL,
    Branch_id char(20) NOT NULL,
    Card_no int NOT NULL,
    Date_out date,
    Due_date date,
);

CREATE TABLE LIBRARY_BRANCH (
    Branch_id char(20) PRIMARY KEY,
    Branch_name varchar2(35),
    Address varchar2(45)
);

CREATE TABLE BORROWER (
    Card_no int PRIMARY KEY,
    Name varchar2(35), 
    Address varchar2(45),
    Phone int
);

ALTER TABLE BOOK
    ADD CONSTRAINT B1 FOREIGN KEY (Publisher_name)
        REFERENCES PUBLISHER (Name);

ALTER TABLE BOOK_AUTHORS
    ADD CONSTRAINT BA_2 FOREIGN KEY (Book_id)
        REFERENCES BOOK (Book_id);

ALTER TABLE BOOK_COPIES
    ADD CONSTRAINT BC_3 FOREIGN KEY (Book_id)
        REFERENCES BOOK (Book_id);

ALTER TABLE BOOK_COPIES
    ADD CONSTRAINT BC_4 FOREIGN KEY (Branch_id)
        REFERENCES LIBRARY_BRANCH (Branch_id);

ALTER TABLE BOOK_LOANS
    ADD CONSTRAINT BL_5 FOREIGN KEY (Book_id)
        REFERENCES BOOK (Book_id);

ALTER TABLE BOOK_LOANS
    ADD CONSTRAINT BL_6 FOREIGN KEY (Branch_id)
        REFERENCES LIBRARY_BRANCH (Branch_id);

ALTER TABLE BOOK_LOANS
    ADD CONSTRAINT BL_7 FOREIGN KEY (Card_no)
        REFERENCES BORROWER (Card_no);

