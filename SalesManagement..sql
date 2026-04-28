CREATE DATABASE Salesmanagementt;
USE Salesmanagementt;

CREATE TABLE CUSTOMER (
	id_cus INT auto_increment primary key,
    name_cus varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(100) not null unique,
    address varchar(100) not null
);

CREATE TABLE PRODUCT (
	id_pro INT auto_increment primary key,
    name_pro varchar(100) not null,
    brand_pro varchar(100) not null ,
    price decimal(10,2) not null ,
    quantity int not null
);

CREATE TABLE ORDERS (
	id_ord int auto_increment primary key,
    date_ord datetime default current_timestamp,
    total decimal(10,2),
    id_cus int,
    foreign key (id_cus) references CUSTOMER (id_cus)
);

CREATE TABLE ORDERS_DETAIL (
	id_ord int,
    id_pro int,
    price decimal(10,2),
    quantity int,
    primary key(id_ord, id_pro),
    foreign key (id_ord) references ORDERS(id_ord),
    foreign key (id_pro) references PRODUCT(id_pro)
);

ALTER TABLE ORDERS
ADD note text;

ALTER TABLE PRODUCT
CHANGE brand_pro brand_name varchar(100);
-- lệnh xóa bảng
 DROP TABLE ORDERS_DETAIL,ORDERS;

INSERT INTO CUSTOMER VALUES
(null,'Nguyen Van A','a@gmail.com','113','BINH NGUYEN VO TAN'),
(null,'Banh Thi B','b@gmail.com','114','DAO QUAN SU'),
(null,'Le Van C', 'c@gmail.com','115','CONG TROI'),
(null,'Hoang Van D','d@gmail.com','116','MAT TRANG'),
(null,'Pham Thi E','e@gmail.com','117','SAO HOA');

INSERT INTO PRODUCT VALUES
(null,'MACBOOK AIR M2','APPLE',36000000,25),
(null,'ROG PHONE','ROG',13000000,40),
(null,'GALAXY S26','SAMSUNG',25000000,30),
(null,'Iphone 17 pro max','APPLE',31000000,28),
(null,'TV XIAOMI','XIAOMI',16000000,19);

INSERT INTO ORDERS VALUES
(null,null,3600000,1,'DON SO 1'),
(null,null,1300000,2,'DON SO 2'),
(null,null,2500000,3,'DON SO 3'),
(null,null,3100000,4,'DON SO 4'),
(null,null,1600000,5,'DON SO 5');

INSERT INTO ORDERS_DETAIL VALUES
(1,1,1600000,1),
(2,2,5900000,1),
(3,3,3200000,5),
(4,4,4100000,3),
(5,5,2160000,2);

SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCT SET price = price * 1.1
WHERE brand_name = 'APPLE'

delete WHERE CUSTOMER
WHERE phone is null;

select * PRODUCT
WHERE price between 10000000 AND 20000000;

