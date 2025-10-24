CREATE DATABASE hospital; 
DROP DATABASE IF EXISTS hospital; 
use hospital; 
CREATE table doctor( 
id int primary key, 
fname varchar(30),
lname varchar(30),
phone varchar(40),
address varchar(80)); 

CREATE table nurse(
P_id int primary key,
PName varchar(30)); 

CREATE table room( 
h_id varchar(40) primary key, 
size float, 
h_id int,
foreign key(h_id) 
references hospital(id));  

CREATE table patient( 
P_id int, 
p_id varchar (40),
name int, 
primary key(P_id,o_id), 
foreign key(P_id)
  references patient(P_id),
  foreign key(o_id) 
  references patient(p_id ));  
  /* add a column to an existin table */
  alter table doctor add pname name; 
  
  /* inserting a record into a customer */ 
  insert into hospital values (1,'hafsa','tabbsum','9098866767','Dockland Dublin','2002-06-27');

create view temporder as 
select p.o_id as ordern,R.P_id, sum(p.name*oi.adress) 
as total from order_payment join patient p 
on p.p_id=Oi.p_id group by p.p_id; 

update order_room, temporder set order_room.total=temporder.total where 
order_room.o_id=temporder.ordern;  



