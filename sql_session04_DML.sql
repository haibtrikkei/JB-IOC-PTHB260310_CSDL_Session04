
create table users(
	user_id serial primary key,
	full_name varchar(50),
	email varchar(100) not null unique,
	phone varchar(12) default '',
	birthday date,
	address varchar(200),
	status boolean,
	date_join date default current_date
);

create table publishers(
	publisher_id serial primary key,
	publisher_name varchar(100) not null unique,
	address varchar(200),
	status boolean
);

create table categories(
	cate_id serial primary key,
	cate_name varchar(100) not null unique,
	status boolean
);
create table books(
	isbn serial primary key,
	title varchar(100) not null unique,
	year_publish int check(year_publish>1900),
	publisher_id int references publishers(publisher_id),
	quantity int check(quantity>=0),
	cate_id int references categories(cate_id)
);

-- tạo bảng tác giả
create table authors(
	author_id serial primary key,
	author_name varchar(50),
	gender boolean,
	birthday date,
	address varchar(200)
);

-- 1 sách có nhiều tác giả
create table author_book(
	author_id int not null references authors(author_id),
	book_id int not null references books(isbn),
	primary key(author_id,book_id)
);

-- bảng phiếu mượn
create table borrows(
	borrow_id serial primary key,
	borrow_date date default current_date,
	return_date date check(return_date>borrow_date),
	return_real_date date check(return_real_date>=return_date),
	user_id int references users(user_id)
);

-- bảng chi tiết phiếu mượn
create table borrows_details(
	borrow_id int not null references borrows(borrow_id),
	book_id int not null references books(isbn),
	quantity int check(quantity>0),
	book_status text,
	primary key(borrow_id,book_id)
);

-- INSERT DATA
-- insert users
insert into users(full_name,email,birthday,address,status) values
('Nguyễn Tiến Thành','thanh@gmail.com','2001-12-21','Ba Đình - Hà Nội',true),
('Lê Thanh Huyền','huyen@gmail.com','2002-02-07','Sóc Sơn - Hà Nội',true),
('Trần Mạnh Quyết','quyet@gmail.com','2001-10-11','Phủ Lý - Ninh Bình',true),
('Nguyễn Mạnh Đức','duc@gmail.com','2002-05-28','Phổ Yên - Thái Nguyên',true);

select * from users;

-- insert publishers
insert into publishers(publisher_name,address,status) values
('NXB Kim Đồng','43 Kim Đồng - Hoàng Mai - Hà Nội',true),
('NXB Giáo Dục','23 Xuân Thuỷ - Cầu Giấy - Hà Nội',true),
('XNB Minh Khai','Phú Nhuận - TPHCM',true),
('NXB Giao Thông','135 Xuân Thuỷ - Cầu Giấy - Hà Nội',true);

select * from publishers;

-- insert categories
insert into categories(cate_name,status) values
('Sách tham khảo',true),
('Sách giáo trình',true),
('Sách tiểu thuyết',true),
('Sách khoa học',true),
('Truyện tranh',true);

select * from categories;

-- insert books
insert into books(title,year_publish,publisher_id,quantity) values
('Toán nâng cao lớp 10',2024,1,100),
('Toán nâng cao lớp 11',2024,1,50),
('Giáo trình toán học cao cấp',2023,2,200),
('Giáo trình tin học cơ sở',2025,2,300),
('Tiểu thuyết hai vạn dặm dưới biển',2022,3,30),
('Tiểu thuyết cây ngô đồng',2020,3,70);

select * from books;
-- update lại dữ liệu cho đúng
update books set cate_id = 1 where isbn = 1;
update books set cate_id = 1 where isbn = 2;
update books set cate_id = 2 where isbn = 3;
update books set cate_id = 2 where isbn = 4;
update books set cate_id = 3 where isbn = 5;
update books set cate_id = 3 where isbn = 6;

-- insert authors
insert into authors(author_name,gender,birthday,address) values
('Nguyễn Minh Tâm',true,'1975-05-11','Ý Yên - Ninh Bình'),
('Trần Quyết Thắng',true,'1978-12-22','Nam Trực - Ninh Bình'),
('Bùi Thế Tâm',true,'1965-09-21','Tiên Lãng - Hải Phòng'),
('Lại Thuý Nga',false,'1979-10-26','Sao Đỏ - Hải Phòng');

select * from authors;

-- insert author_book
insert into author_book(author_id,book_id) values
(1,1),(1,2),(2,3),(2,4),(4,5),(4,6);

select * from author_book;

insert into borrows(borrow_date,return_date,return_real_date,user_id) values
('2026-03-11','2026-04-15',null,1),
('2025-10-30','2025-12-02','2025-12-05',2);

insert into borrows(borrow_date,return_date,return_real_date,user_id) values
('2026-02-25','2026-03-15',null,3);

select * from borrows;

-- insert borrows_details
insert into borrows_details(borrow_id,book_id,quantity,book_status) values
(1,1,3,'Sách mới - nguyên vẹn'),
(1,2,3,'Sách cũ - thiếu trang 30,50'),
(2,3,5,'Sách mới - nguyên vẹn'),
(2,1,2,'Sách mới - nguyên vẹn'),
(3,1,1,'Sách cũ - rách trang bìa'),
(3,2,5,'Sách mới - nguyên vẹn');

select * from borrows_details;

-- Câu lệnh xoá hết dữ liệu bảng borrows: Sẽ bị lỗi vì có giá trị khoá ngoại tham chiếu đến
-- từ bảng borrows_details
delete from borrows;

TRUNCATE TABLE borrows, borrows_details RESTART IDENTITY;
-- Xoá dữ liệu bảng borrows_details
delete from borrows_details;

-- SELECT DATA
select * from users;

-- Hiển thị những người quê Hà Nội
select * from users where address ilike '%Hà Nội';

-- Phân trang với limit và offset
select * from users limit 3 offset 0; -- Trang đầu tiên của dữ liệu (lấy ra 3 bản ghi)
select * from users limit 3 offset 3; -- Trang thứ 2 của dữ liệu (lấy ra 3 bản ghi)
-- Một trang có k dữ liệu thì chỉ số đầu của các trang: 0, k, 2k, 3k,4k  
-- Trang thứ n: (n-1)*k

select * from users;
-- update giá trị null cho cột phone
update users set phone = null where user_id in (1,3);

-- sụng dụng is null
select * from users where phone is null;
select * from users where phone is not null;


-- distinct trạng thái sách mượn
select distinct book_status from borrows_details;

select * from books order by quantity asc;
select * from books order by quantity desc;

-- Hiển thị các sách có số lượng từ 100 đến 300 cuốn
select * from books where quantity between 100 and 300;

-- Hiển thị các sách có ngày mượn là năm 2025:
select * from borrows where extract(year from borrow_date)=2026;




