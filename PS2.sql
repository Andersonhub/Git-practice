create database ps2_library;



create table books(
Book_ID int primary key,
Title varchar(100) not null,
Author varchar(50)  not null,
Genre varchar(30),
Publication_Year INT,
Price decimal(10,2),
Stock int
);

INSERT INTO Books (Book_ID, Title, Author, Genre, Publication_Year, Price, Stock) VALUES
(101, 'Cosmic Adventure',          'John Stellar',     'Science Fiction', 2005, 25.90,  8),
(102, 'Mystic Fantasy Adventure',  'Jane Bright',      'Fantasy',         2003, 30.00, 12),
(103, 'The Haunted Manor',         'Kelly Night',      'Horror',          1998, 15.00,  3),
(104, 'Data Structures 101',       'James Bond',       'Education',       2012, 45.00,  7),
(105, 'Galactic Wars',             'John Stellar',     'Science Fiction', 1999, 22.50,  4),
(106, 'Romantic Escape',           'Julia Rose',       'Romance',         2007, 18.00,  9),
(107, 'Future of AI',              'Alan Turington',   'Science Fiction', 2018, 55.00,  6),
(108, 'Ancient Myths',             'George Hill',      'Fantasy',         1985, 12.00,  2),
(109, 'Ocean Adventure',           'Jacob Miles',      'Adventure',       2001, 12.50, 10),
(110, 'Space Adventure Chronicles','Jack Ryan',        'Science Fiction', 2008, 35.75, 11),
(111, 'Nightmare Tales',           'John Stellar',     'Horror',          2004,  9.99, 20),
(112, 'Fantasy of Dragons',        'Emily Stone',      'Fantasy',         1995, 19.00, 15);


/* 1. Filter Books Using WHERE with Multiple Conditions
Write a query to find all books:
Published after the year 2000 (PublicationYear > 2000)
With a price greater than $20 (Price > 20)
Belonging to the "Science Fiction" or "Fantasy" genre (Genre). */

select * from Books
where Publication_Year > 2000
and Price > 20
and (Genre = 'Science Fiction' OR Genre = 'Fantasy');

/*Genre IN ('Science Fiction', 'Fantasy')*/

/* 2. Use of NOT Operator
Write a query to find all books that:
Are not in the "Horror" genre
Have more than 5 copies in stock. */

select * from Books
where Genre != 'Horror'
and Stock > 5;

/*3. Using LIKE for Pattern Matching	
Write a query to find books with titles:	
Containing the word "Adventure" anywhere in the title (Title LIKE '%Adventure%').	
Written by authors whose names start with the letter "J" (Author LIKE 'J%'). */

select * from Books
where Genre like '%Adventure%'
and Author like 'J%';

/*4. Using BETWEEN Operator
Write a query to find all books:
Published between 1990 and 2010 (PublicationYear BETWEEN 1990 AND 2010).
Priced between $10 and $50 (Price BETWEEN 10 AND 50).*/

select * from Books 
where Publication_Year between 1990 and 2010
and Price between 10 and 50;

/* 5. Combined Query
Write a query that combines all the above conditions to find books that:
Are published after the year 2000 and belong to the "Science Fiction" genre.
Are not in the "Horror" genre.
Have "Adventure" in the title or were written by authors starting with "J".
Have a price between $10 and $50 and were published between 1990 and 2010. */

select * from Books
where Publication_Year > 2000 and Genre = 'Science Fiction'
and Genre != 'Horror'
and Title like 'Adventure' or Author like 'J%'
and price between 10 and 50;

