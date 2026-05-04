create database khao_sat02;
use khao_sat02;

create table FuelTypes (
	fuel_type_id VARCHAR(5) primary key not null,
	fuel_name VARCHAR(100) not null,
	supplier VARCHAR(100) not null,
	current_stock DECIMAL(10,2) not null,
	price_per_liter DECIMAL(10,2) not null,
	status VARCHAR(20) not null
);

create table Pumps (
	pump_id VARCHAR(5) primary key not null,
	pump_location VARCHAR(100) not null,
	fuel_type_id VARCHAR(5) not null,
	last_maintenance DATE,
	pump_type VARCHAR(50) not null
);

create table Transactions (
	transaction_id INT primary key not null auto_increment,
	pump_id VARCHAR(5) not null,
	customer_name VARCHAR(100),
	transaction_date DATETIME not null,
	liters_sold DECIMAL(10,2) not null,
	total_amount DECIMAL(12,2)
);

create table Staff (
	staff_id VARCHAR(5) primary key not null, 
	full_name VARCHAR(100) not null,
	shift_type VARCHAR(50) not null,
	phone VARCHAR(15) not null, 
	base_salary DECIMAL(10,2) not null
);

alter table FuelTypes
modify price_per_liter DECIMAL(10,2) check (price_per_liter > 0);

alter table FuelTypes
modify status VARCHAR(20) default 'Available';

alter table Staff 
add rating INT check (rating >= 1 and rating <= 5);

insert into FuelTypes values
('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'), 
('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'), 
('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'), 
('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'), 
('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');

insert into Pumps values	
('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'), 
('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'), 
('P03', 'Khu B1', 'F03', '2025-02-15', 'High-Speed'), 
('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'), 
('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital');

insert into Transactions values
(1, 'P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
(2, 'P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00), 
(3, 'P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00), 
(4, 'P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
(5, 'P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00), 
(6, 'P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00);

insert into Staff values
('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678',8000000.00),
('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00), 
('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00), 
('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00), 
('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);

update Staff
set shift_type = 'Night'
where staff_id = 'S02';

set SQL_SAFE_UPDATES = 0;
update FuelTypes 
set price_per_liter = price_per_liter*0.98
where supplier = 'Petrolimex';

delete from Transactions
where liters_sold < 10;

update FuelTypes 
set status = 'Out of stock'
where current_stock < 1000;

update Transactions
set customer_name = 'Khách vãng lai'
where customer_name is null;

select *
from FuelTypes 
where price_per_liter between 20000 and 25000;

select full_name, phone
from Staff
where full_name like 'Nguyễn%';

select fuel_name, supplier
from FuelTypes 
order by current_stock desc;

select *
from Staff
order by base_salary desc
limit 3;

select *
from Transactions 
where month(transaction_date) = 11
and year(transaction_date) = 2025; 

select *
from FuelTypes 
where fuel_name like 'Xăng%' or fuel_name like '%Diesel';

select *
from Transactions 
where liters_sold between 15 and 45;

select *
from Staff 
order by full_name 

