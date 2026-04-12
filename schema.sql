/**
 * Update 2023
 * Powered by Evilnapsis
 * **/
create database inventiolite;
use inventiolite;
set sql_mode='';

create table user(
	id int not null auto_increment primary key,
	name varchar(50) not null,
	lastname varchar(50),
	username varchar(50) unique, 
	email varchar(255) unique not null, 
	password varchar(60) not null,
	image varchar(255) default null,
	is_active boolean not null default 1,
	is_admin boolean not null default 0,
	created_at datetime default current_timestamp,
	updated_at datetime default current_timestamp on update current_timestamp, 
	INDEX idx_email (email), 
	INDEX idx_username (username) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

insert into user(name,lastname,email,password,is_active,is_admin,created_at) 
values ("Administrador", "","admin@inventiolite.com","90b9aa7e25f80cf4f64e990b78a9fc5ebd6cecad",1,1,NOW());

create table category(
	id int not null auto_increment primary key,
	image varchar(255) default null,
	name varchar(50) not null,
	description text,
	created_at datetime default current_timestamp,
	updated_at datetime default current_timestamp on update current_timestamp,
	INDEX idx_name (name) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

create table product(
	id int not null auto_increment primary key,
	image varchar(255) default null,
	barcode varchar(50) unique, 
	name varchar(50) not null,
	description text,
	inventary_min int default 10 check (inventary_min >= 0), 
	price_in decimal(10,2) not null, 
	price_out decimal(10,2) not null,
	unit varchar(20) not null, 
	presentation varchar(50),
	user_id int not null,
	category_id int,
	created_at datetime default current_timestamp,
	updated_at datetime default current_timestamp on update current_timestamp,
	is_active boolean default 1,
	foreign key (category_id) references category(id) on delete set null, 
	foreign key (user_id) references user(id) on delete restrict, 
	INDEX idx_barcode (barcode),
	INDEX idx_category (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

create table person(
	id int not null auto_increment primary key,
	image varchar(255) default null,
	name varchar(255) not null,
	lastname varchar(50),
	company varchar(50),
	address1 varchar(255), 
	address2 varchar(255),
	phone1 varchar(20), 
	phone2 varchar(20),
	email1 varchar(100),
	email2 varchar(100),
	kind enum('1','2') not null, 
	created_at datetime default current_timestamp,
	updated_at datetime default current_timestamp on update current_timestamp,
	INDEX idx_kind (kind),
	INDEX idx_email1 (email1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

create table operation_type(
	id int not null auto_increment primary key,
	name varchar(50) not null unique
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

insert into operation_type (name) values ("entrada");
insert into operation_type (name) values ("salida");

create table box(
	id int not null auto_increment primary key,
	created_at datetime default current_timestamp,
	closed_at datetime null, 
	is_open boolean default 1 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

create table sell(
	id int not null auto_increment primary key,
	person_id int null, 
	user_id int not null,
	operation_type_id int default 2,
	box_id int not null,
	total decimal(12,2) not null default 0, 
	cash decimal(12,2) default 0, 
	discount decimal(10,2) default 0, 
	created_at datetime default current_timestamp,
	INDEX idx_box (box_id),
	INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

create table operation(
	id int not null auto_increment primary key,
	product_id int not null,
	q decimal(10,3) not null, 
	operation_type_id int not null,
	sell_id int,
	created_at datetime default current_timestamp,
	INDEX idx_product (product_id),
	INDEX idx_sell (sell_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

create table configuration(
	id int not null auto_increment primary key,
	short varchar(50) unique not null, -- 
	name varchar(255) unique not null,
	kind enum('1','2','3') not null, -- 
	val varchar(255),
	updated_at datetime default current_timestamp on update current_timestamp
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

insert into configuration(short,name,kind,val) values
("title","Titulo del Sistema",2,"Inventio Lite"),
("use_image_product","Utilizar Imagenes en los productos",1,"0"),
("active_clients","Activar clientes",1,"0"),
("active_providers","Activar proveedores",1,"0"),
("active_categories","Activar categorias",1,"0"),
("active_reports_word","Activar reportes en Word",1,"0"),
("active_reports_excel","Activar reportes en Excel",1,"0"),
("active_reports_pdf","Activar reportes en PDF",1,"0");
