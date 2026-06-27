create database ea_viagens; 
use EA_viagens;


create table pacote 
(
	id_pacote int primary key auto_increment, 
	destino varchar(60) not null,  
	dt_inicio date not null,  
	dt_fim date not null,    
	vagas int not null,  
	nome_pacote varchar(60) not null,  
	vl_pacote decimal(10,2) not null  
); 

create table gerenciamento_pg 
(
	id_pg int primary key auto_increment,
	forma_pg varchar(60) not null,  
	dt_pg date not null,  
	valor decimal(10,2) not null,  
	id_cliente int,
	id_pacote int
); 

create table cliente 
( 
	id_cliente int primary key auto_increment,
	doc_pf char(11) unique,  
	dt_nascimento date,  
	documento_pj char(14) unique,  
	nome varchar(60) not null,  
	telefone char(11) not null,  
	email varchar(60) not null
); 

create table Reserva 
( 
	id_reserva int primary key auto_increment,
	dt_reserva date not null,
	status_ varchar(60) not null,  
	id_pacote int,  
	id_pg int,  
	id_cliente int   
); 

create table morto_cliente (
	id_cliente int primary key auto_increment,
	doc_pf char(11) unique,  
	dt_nascimento date,  
	documento_pj char(14) unique,  
	nome varchar(60) not null,  
	telefone char(11) not null,  
	email varchar(60) not null
);



alter table reserva add foreign key(id_pacote) references pacote (id_pacote);
alter table reserva add foreign key(id_pg) references gerenciamento_pg (id_pg);
alter table reserva add foreign key(id_cliente) references cliente (id_cliente);
alter table gerenciamento_pg add foreign key(id_cliente) references cliente (id_cliente);
alter table gerenciamento_pg add foreign key(id_pacote) references pacote (id_pacote);