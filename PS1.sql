
CREATE TABLE Books (
Book_ID SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),
Price DECIMAL(10,2) CHECK (Price > 0),
Category VARCHAR(200) CHECK (Category IN ('Fiction', 'Non-Fiction', 'Sci-Fi', 'Biography')),
Published_Year INT CHECK (Published_Year >= 1900)
);


create table Customers(
Customer_ID int primary key,
Name varchar(100) not null,
Email varchar(100) unique,
Registration_Date date default current_date
);

insert into books (Book_ID, Title, Author, Price, Category, Published_year) values
(101,'Galactic Tales','A. Star',399.00,'Fiction',2010),
(102,'Deep Thinking','M. Logic',550.00,'Non-Fiction', 2018),
(103,'Space-Time Legends','N. Quantum',450.00,'Sci-Fi',2022),
(104,'Life of a Genius','B. Writer',300.00,'Biography',1998),
(105,'Future Worlds','C. Cosmos',499.00,'Sci-Fi',2005);
 

insert into customers (Customer_ID,Name, Email) values
(1,'Alice Roy','alice.roy@example.com'),
(2,'Brian Kumar','brian.kumar@example.com'),
(3,'Sneha Patel','sneha.patel@example.com');

#1. Increase price of all Sci-Fi books by 10%

update books
set Price = Price * 1.10
where Category = 'Sci-Fi';

#2. Change email of customer with CustomerID = 2

update customers
set Email = "brian.k@email.com"
where Customer_ID = 2;

# Select query
#1. All details of books published after the year 2000

select * from books
where Published_year > 2000;

#2. Distinct categories of books (uses DISTINCT)

select distinct(Category) from books;

#3. Total number of books in each category

select Category, count(*) as number_of_books from books
group by 1
order by 2 desc;

#4 Retrieve all customer names who registered in the current month.

select * from Customers
WHERE EXTRACT(MONTH FROM Registration_Date) = EXTRACT(MONTH FROM CURRENT_DATE);

