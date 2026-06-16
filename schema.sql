--  =======table======

-- 1. Users Table
create table users (
  user_id serial primary key ,
  full_name varchar(100) not null, 
  email varchar(100) not null, 
  role varchar(50),
  phone_number varchar(50)
);
  

-- 2. Matches Table 
create table matches (
  match_id serial primary key, 
  fixture varchar(100) not null ,
  tournament_category varchar(100) not null ,
  base_ticket_price int,
  match_status varchar(10)
);

-- 3. Bookings Table
  
create table bookings (
  booking_id serial primary key,
  user_id int not null references users(user_id),
  match_id int not null references matches(match_id),
  seat_number varchar(10),
  payment_status varchar(10),
  total_cost int
);