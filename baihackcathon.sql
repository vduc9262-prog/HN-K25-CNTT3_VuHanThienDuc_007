create database hackcathon;
 
 use hackcathon;

 create table Customers(
 customer_id VARCHAR(5) primary key not null,
full_name VARCHAR(100) not null,
email VARCHAR(100) UNIQUE not null,
phone VARCHAR(15) UNIQUE not null
 );

 create table Brands(
 brand_id VARCHAR(5) not null primary key, 	
 brand_name VARCHAR(100) UNIQUE not null
 );
 
 create table Products (
 product_id VARCHAR(5) primary key not null,
 product_name VARCHAR(100)UNIQUE not null,
 brand_id VARCHAR(5)  not null,
 price DECIMAL(10, 2) not null,
 stock INT,
 foreign key (brand_id) references Brands (brand_id)
 );
 
 create table Orders (
 order_id INT primary key not null auto_increment,
customer_id VARCHAR(5) not null ,
product_id VARCHAR(5) not null ,
status varchar(20) check (status = ('Pending','Completed','Cancelled')) not null,
order_date DATE not null ,
foreign key (customer_id) references Customers(customer_id),
foreign key (product_id) references Products (product_id)
 );
 
-- bảng Customers
insert into Customers
values 
('C01','Nguyễn Văn An','an.nv@gmail.com',0911111111),
('C02','Nguyễn Thị Mai','mai.nt@gmail.com',0922222222),
('C03','Trần Quang Hải','hai.tq@gmail.com',0933333333),
('C04','Phạm Bảo Ngọc','ngoc.pb@gmail.com',0944444444),
('C05','Vũ Đức Đam','dam.vd@gmail.com',0955555555); 
 
--  bảng Brands
 insert into Brands
values 
('B01','Apple'),
('B02','Samsung'),
('B03','Sony'),
('B04','Dell');

--  bảng Products
insert into Products
values('P01','iPhone 15 Pro Max','B01',30000000.00,10),
('P02','MacBook Pro M3','B01',45000000.00,5),
('P03','Galaxy S24 Ultra','B02',25000000.00,20),
('P04','PlayStation 5','B03',15000000.00,8),
('P05','Dell XPS 15','B04',35000000.00,15);

-- bảng Orders
insert into Orders (customer_id,product_id,status,order_date)
values
('C01','P01','Pending','2025-10-01'),
('C02','P03','Completed','2025-10-02'),
('C01','P02','Completed','2025-10-03'),
('C04','P05','Cancelled','2025-10-04'),
('C05','P01','Pending','2025-10-05');



set sql_safe_updates = 0;


-- Sản phẩm 'Dell XPS 15' vừa được nhập thêm hàng, hãy tăng stock thêm 10 sản phẩm và tăng price lên 5%.
update Products 
set stock = stock + 10 and price = price * 1.05
where product_id = 'P05';


-- Cập nhật số điện thoại của khách hàng có customer_id = 'C03' thành '0999999999'.

update Customers
set phone = 0999999999
where customer_id = 'C03';


-- Xóa tất cả các bản ghi đơn hàng trong bảng Orders có trạng thái là 'Completed' và được đặt trước ngày '2025-10-03'.
delete from Orders 
where status = 'Completed' 
and order_date < '2025-10-03';


-- Liệt kê các sản phẩm gồm product_id, product_name, price có giá bán từ 15,000,000 đến 30,000,000 và đang có stock > 0.
select  product_id, product_name, price 
from Products 
where price = price between (15000000 and 30000000) 
and stock = stock > 0; 
 
 
-- Lấy thông tin full_name, email của những khách hàng có họ là 'Nguyễn'.
 select ull_name, email 
 from Customers 
 where full_name like 'Nguyễn%';
 
 
--  Hiển thị danh sách đơn hàng gồm order_id, customer_id, order_date. Sắp xếp theo order_date giảm dần.
 select order_id, customer_id, order_date
 from Orders
 order by order_date desc;
 
 
--  Lấy ra 3 sản phẩm có giá bán (price) đắt nhất trong cửa hàng
select *
from Products
order by price desc
limit 3;


-- Hiển thị danh sách product_name, stock từ bảng Products, bỏ qua 2 sản phẩm đầu tiên và lấy 2 sản phẩm tiếp theo (Phân trang).
select product_name, stock 
from Products
limit 2
OFFSET 2;





 
 
 
 
 