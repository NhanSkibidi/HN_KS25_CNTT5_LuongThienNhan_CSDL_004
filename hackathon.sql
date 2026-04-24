create database hackathon;
use hackathon;

-- bảng customer
create table customer(
    customer_id varchar(5) not null primary key,
    customer_name varchar(100) not null,
    customer_email varchar(100) unique not null,
    customer_phone varchar(15) unique not null,
    customer_address varchar(255) not null
);
-- bảng product
create table product(
    product_id varchar(5) not null primary key,
    product_name varchar(50) not null,
    product_price decimal(10,2) not null,
    category varchar(20) not null,
    stock_quantity int not null
);
-- bảng orders
create table orders( 
    order_id int primary key auto_increment,
    order_date date not null,
    order_quantity int not null,
    total_amount decimal(10,2) not null,
    customer_id varchar(5) not null,
    product_id varchar(5) not null,
    foreign key (customer_id) references customer(customer_id),
    foreign key (product_id) references product(product_id)
);
-- bảng payment
create table payment(
    payment_id int primary key auto_increment,
    payment_method varchar(50) not null,
    payment_date date not null,
    payment_status varchar(50) not null,
    order_id int not null,
    foreign key (order_id) references orders(order_id)
);
-- insert dữ liệu customer
insert into customer (customer_id, customer_name, customer_email, customer_phone, customer_address) values
('C001','nguyen anh tu','tu.nguyen@example.com','0987654321','hanoi'),
('C002','tran thi mai','mai.tran@example.com','0987654322','ho chi minh'),
('C003','le minh hoang','hoang.le@example.com','0987654323','danang'),
('C004','pham hoang nam','nam.pham@example.com','0987654324','hue'),
('C005','vu minh thu','thu.vu@example.com','0987654325','hai phong');
-- insert dữ liệu product
insert into product (product_id, product_name, product_price, category, stock_quantity) values
('P001','laptop dell',15000.00,'electronics',10),
('P002','iphone 15',20000.00,'electronics',5),
('P003','t-shirt',200.00,'clothing',50),
('P004','running shoes',1500.00,'footwear',20),
('P005','table lamp',500.00,'furniture',15);
-- insert order
insert into orders (order_id, customer_id, product_id,order_date,order_quantity,total_amount) values
('1','c001','p001','2025-06-01','1','15000.00'),
('2','c002','p003','2025-06-02','2','400.00'),
('3','c003','p002','2025-06-03','1','20000.00'),
('4','c001','p004','2025-06-03','1','1500.00'),
('5','c005','p004','2025-06-03','2','30000.00');
-- insert payment
insert into payment (payment_id,order_id,payment_date,payment_method,payment_status) values
('1','1','2025-06-01','banking','paid'),
('2','2','2025-06-02','cash','paid'),
('3','3','2025-06-03','credit card','paid'),
('4','4','2025-06-04','banking','pending'),
('5','5','2025-06-05','credit card','paid');
-- phần 2
-- cập nhật thông tin khác hàng
update customer
set customer_phone = '0999888777'
where customer_id = 'C001';
-- thay đổi kho hàng
update product
set stock_quantity = stock_quantity + 50,
    product_price = product_price * 1.1
where product_id = 'P003';
-- xóa 
delete from payment
where payment_status = 'pending'
  and payment_method = 'banking'
  and payment_id > 0;
-- liệt kê
select product_id, product_name, product_price
from product
where category = 'electronics'
  and product_price > 10000;
-- lấy thông tin khách có họ 'nguyen'
select customer_name, customer_email, customer_address
from customer
where customer_name like 'nguyen%';
-- hiện thị danh sách sắp xếp giảm dần
select order_id, order_date, total_amount
from orders
order by total_amount desc;
-- lấy thông tin thanh toán mới nhất
select *
from payment
order by payment_date desc
limit 3;
-- hiện thị thông tin sản phẩm , bỏ 2 bản đầu tiên , lấy 3 bản tiếp theo
select product_id, product_name
from product
limit 3 offset 2;
-- phần 3
-- hiện thị danh sách
select o.order_id, c.customer_name, p.product_name, o.total_amount
from orders o
join customer c on o.customer_id = c.customer_id
join product p on o.product_id = p.product_id
where o.total_amount > 1000;
-- liệt kê sản phẩm
select p.product_id, p.product_name, o.order_id
from product p
left join orders o on p.product_id = o.product_id;
-- tính tổng sản phẩm
select p.category, sum(o.total_amount) as total_revenue
from orders o
join product p on o.product_id = p.product_id
group by p.category;
-- Avg
select o.order_id, c.customer_name, o.total_amount
from orders o
join customer c on o.customer_id = c.customer_id
where o.total_amount > (select avg(total_amount) from orders);




