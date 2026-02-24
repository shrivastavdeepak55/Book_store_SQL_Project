-- Retrieve all books in the "Fiction" genre
select * from books
where genre = 'fiction' ;

-- Find books published after the year 1950
select * from books
where published_year > 1950;

-- List all customers from the Canada

select * from customers
where country = 'canada';

-- Show orders placed in November 2023
select * from orders
where Order_Date between '2023-11-01' and '2023-11-30';

-- Retrieve the total stock of books available
select sum(stock) from Books;

-- Find the details of the most expensive book
select * from Books
order by price desc
limit 1;

-- Show all customers who ordered more than 1 quantity of a book
select customers.Name, orders.Quantity as quantity from customers
join orders on customers.Customer_ID = orders.Customer_ID
where Quantity >1

order by Quantity desc;

-- Retrieve all orders where the total amount exceeds $20
select * from orders
where total_amount >'20';

-- List all genres available in the Books table
select Genre from books
group by genre;

-- Find the customer who spent the most on orders
select * from books
where stock = '0'
order by Stock asc;

-- Calculate the stock remaining after fulfilling all orders
select round(sum(Total_Amount),2) as Revenue from orders;

-- Retrieve the total number of books sold for each genre
select books.Genre, sum(orders.Quantity) from books
join orders on books.Book_ID = orders.Book_ID
group by books.Genre;

-- Find the average price of books in the "Fantasy" genre
select avg(Price) as avg_price from books
where Genre = 'fantasy';

-- List customers who have placed at least 2 orders
select customers.Customer_ID, customers.name, count(orders.Order_ID) as Count_customer from customers
join orders on customers.Customer_ID = orders.Customer_ID
group by customers.Name, customers.Customer_ID
having count_customer >= '2';

-- Find the most frequently ordered book
select orders.Book_ID, books.Title, count(orders.Order_ID) as count_Books from orders
join books on orders.Book_ID = books.Book_ID
group by orders.Book_ID, books.Title
having count_books <='4'
order by count_books desc
;

-- Show the top 3 most expensive books of 'Fantasy' Genre
select * from books
where Genre = 'fantasy'
order by price desc
limit 3;

-- Retrieve the total quantity of books sold by each author
select books.Author, sum(orders.Quantity) Total_books_sold from books
join orders on books.Book_ID = orders.Book_ID
group by books.Author
order by Total_books_sold desc;

-- List the cities where customers who spent over $30 are located
select distinct(customers.City), orders.Total_Amount from customers
join orders on customers.Customer_ID = orders.Customer_ID
where orders.Total_Amount >='30';

-- Find the customer who spent the most on orders
select customers.Customer_ID, customers.name, round(sum(orders.Total_Amount),2) as Total_sales from
customers join orders on customers.Customer_ID = orders.Customer_ID
group by customers.Customer_ID, customers.name
order by total_sales desc limit 5;

-- Calculate the stock remaining after fulfilling all orders
select books.Book_ID,books.Title,books.Stock, 
coalesce(sum(quantity),0) As Order_quantity, books.Stock - coalesce(sum(quantity),0) As Remain_quantity
 from books left join orders on
books.Book_ID = orders.Book_ID 
group by books.Book_ID,books.Title,books.Stock
order by books.Book_ID asc;

