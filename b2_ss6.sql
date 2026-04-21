create database hotelT;
use hotelT;

create table Rooms (
    room_id int auto_increment primary key,
    hotel_id int not null,
    room_name varchar(100) not null,
    price_per_night decimal(18,2) not null
);
insert into Rooms (hotel_id, room_name, price_per_night) values
(1, 'Phòng đơn tiêu chuẩn', 500000),
(1, 'Phòng đôi view vườn', 800000),
(1, 'Suite cao cấp', 1500000),
(2, 'Phòng đơn giá rẻ', 300000),
(2, 'Phòng đôi view biển', 1200000);
select hotel_id, min(price_per_night) as cheapest_price
from Rooms
group by hotel_id;
