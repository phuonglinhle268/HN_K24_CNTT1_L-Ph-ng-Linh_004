create database hackathon;
use hackathon;

-- PHẦN 1: Tạo CSDL và các bảng:
-- 1. Tạo bảng
create table Users(
	user_id varchar(5) primary key,
    user_name varchar(100),
    user_email varchar(100) unique,
    user_phone varchar(15) unique
);

create table Products(
	product_id varchar(5) primary key,
    product_name varchar(150),
    product_price decimal(10,2),
    stock_quantity int
);

create table Orders(
	order_id int auto_increment primary key,
    user_id varchar(5),
    order_date date,
    total_price decimal(10,2),
    order_status varchar(20) default 'Pending',
    
    foreign key (user_id) references User(user_id)
);

create table Order_details(
	order_detail_id int auto_increment primary key,
    order_id int,
    product_id varchar(5),
    quantity int,
    unit_price decimal(10,2),
    
    foreign key (order_id) references Orders(order_id),
    foreign key (product_id) references Product(product_id)
);

-- Insert dữ liệu vào bảng
insert into Users(user_id, user_name, user_email, user_phone) values
	('U001','Nguyễn Văn An','an.nguyen@gmail.com','0912345678'),
    ('U002','Trần Thị Bích','bich.tran@gmail.com','0923456789'),
    ('U003','Lê Hoàng Minh','minh.le@gmail.com','0934567890'),
    ('U004','Phạm Thu Hà','ha.pham@gmail.com','0945678901'),
    ('U005','Võ Quốc Huy','huy.vo@gmail.com','0956789012');
select * from Users;

insert into Products(product_id, product_name, product_price, stock_quantity) value
	('P001','Áo thun nam','199000','50'),
    ('P002','Quần jean nữ','399000','40'),
    ('P003','Giày sneaker','899000','30'),
    ('P004','Túi xách thời trang','599000','20'),
    ('P005','Đồng hồ đeo tay','1299000','15');
    
insert into Orders(user_id, order_date, total_price, order_status) values
	('U001', '2025-03-01', '1098000', 'Completed'),
    ('U002', '2025-03-02', '399000', 'Completed'),
    ('U003', '2025-03-03', '1798000', 'Processing'),
    ('U001', '2025-03-04', '5990000', 'Cancelled'),
    ('U004', '2025-03-05', '1299000', 'Pending');
select * from Orders;

insert into Order_details(order_id, product_id, quantity, unit_price) values
	(1, 'P001', 2, '199000'),
    (2, 'P003', 1, '899000'),
    (3, 'P002', 1, '399000'),
    (4, 'P005', 1, '1299000'),
    (5, 'P004', 1, '599000');
    
-- 3. Cập nhật số điện thoại của người dùng có user_id = 'U003' thành "096532628"
update Users
set user_phone = '096532628' where user_id = 'U003';

-- 4. Cập nhật order_status thành "Cancelled" với đơn hàng có order_id = 3
update Orders
set order_status = 'Cancelled' where order_id = 3;

-- 5. Xxóa tất cả các bản ghi trong bảng Order có order_status là "Cancelled" và order_date trước ngày "2025-03-04"
delete from Orders
where order_status = 'Cancelled' and order_date < '2025-03-04';


-- PHẦN 2: Truy vấn dữ liệu cơ bản
-- 6. Liệt kê danh sách các đơn hàng gồm các cột: order_id, order_date, order_status có trạng thái là 'Completed' và
-- ngày đặt hàng sau ngày “2025-03-01”
select order_id, order_date, order_status
from Orders where order_status = 'Completed' and order_date > '2025-03-01';

-- 7. Lấy thông tin user_name, user_phone, user_email, của những người dùng có số điện thoại bắt đầu bằng “09”
select user_name, user_email, user_phone
from Users where user_phone like '09%';

-- 8. Hiển thị danh sách tất cả các đơn hàng gồm: order_id, user_id, order_date
-- Kết quả sắp xếp theo (order_date) giảm dần
select order_id, user_id, order_date
from Users order by order_date desc;

-- 9. Lấy 3 bản ghi đầu tiên trong bảng Order có order_status là 'Completed'
select * from Orders 
where order_status = 'Completed' 
order by order_id limit 3;

-- 10. Hiển thị thông tin gồm mã người dùng (user_id) và tên người dùng (user_name) từ bảng User
-- bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo
select user_id, user_name
from Users order by user_id limit 3 offset 2;


-- PHẦN 3: Truy vấn dữ liệu nâng cao
-- 11. Hiển thị danh sách đơn hàng gồm: order_id, user_name, order_date, total_price
-- Chỉ lấy những đơn hàng có order_status = 'Completed'
select
	o.order_id,
    u.user_name,
    o.order_date,
    o.total_price
from Orders o 
join Users u on u.user_id = o.user_id
where o.order_status = 'Completed';


-- 12. Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng 
-- Kết quả bao gồm cả những sản phẩm chưa từng được bán
select 
	 p.product_id,
     p.product_name,
     o.order_id
from Products p 
left join Orders o on od.product_id = p.product_id
group by p.product_id, p.product_name;


-- 13. Tính tổng số đơn hàng theo từng (order_status)
-- Kết quả hiển thị 2 cột: order_status và Total_Order
select
	order_status,
	count(*) as total_order
from Orders ;


-- 14. Thống kê số lượng đơn hàng của mỗi người dùng. 
-- Hiển thị user_id và Count_Order. 
-- Chỉ hiện những người dùng có từ 2 đơn hàng trở lên
select
	u.user_id,
	count(*) as count_order
from Orders group by user_id;
    
-- 15. Lấy thông tin các đơn hàng gồm: (order_id, order_date, total_price) có 
-- total_price lớn hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order
select 
	order_id,
    order_date,
    total_price
from Orders where total_price > (select avg(total_price) from Orders);

-- 16. Hiển thị user_name và user_phone của những người dùng đã từng mua sản phẩm có product_name là “Giày sneaker”

    
-- 17. Hiển thị thông tin tổng hợp gồm: order_id, user_name, product_name, quantity và unit_price.














