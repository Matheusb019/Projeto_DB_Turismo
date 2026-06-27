use ea_viagens;
select * from reserva;
select * from pacote;
select * from cliente;
select * from gerenciamento_pg;


-- reserva
insert into reserva ( dt_reserva, status_) 
	values
		('2026-04-01', 'pendente'),
		('2026-04-02', 'confirmada'),
		('2026-04-03', 'cancelada'),
		('2026-04-04', 'confirmada'),
		('2026-04-05', 'pendente'),
		('2026-04-06', 'confirmada'),
		('2026-04-07', 'cancelada'),
		('2026-04-08', 'pendente'),
		('2026-04-09', 'confirmada'),
		('2026-04-10', 'pendente');

UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '6', `id_pg` = '11', `id_cliente` = '11' WHERE (`id_reserva` = '1');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '1', `id_pg` = '12', `id_cliente` = '26' WHERE (`id_reserva` = '2');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '8', `id_pg` = '13', `id_cliente` = '27' WHERE (`id_reserva` = '3');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '7', `id_pg` = '14', `id_cliente` = '12' WHERE (`id_reserva` = '4');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '9', `id_pg` = '15', `id_cliente` = '13' WHERE (`id_reserva` = '5');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '10', `id_pg` = '16', `id_cliente` = '14' WHERE (`id_reserva` = '6');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '1', `id_pg` = '6', `id_cliente` = '6' WHERE (`id_reserva` = '7');
UPDATE `ea_viagens`.`reserva` SET `id_pacote` = '1', `id_pg` = '1', `id_cliente` = '1' WHERE (`id_reserva` = '8');


-- pacotes
insert into Pacote(destino, dt_inicio, dt_fim, vagas, nome_pacote, vl_pacote)
	values
		('Nordeste do Brasil', '2026-09-10', '2026-09-17', 20, 'Alma Nordestina', 6800.00),
		('Floresta Amazônica', '2026-07-05', '2026-07-11', 12, 'Essência Amazônica', 8500.00),
		('Minas Gerais', '2026-05-15', '2026-05-20', 15, 'Serenidade Mineira', 4200.00),
		('Serra Gaúcha', '2026-08-01', '2026-08-07', 18, 'Encantos da Alma', 5600.00),
		('Chapada dos Veadeiros', '2026-06-10', '2026-06-15', 12, 'Refúgio Essencial', 5900.00),
		('Itália', '2026-04-20', '2026-04-30', 15, 'Alma Mediterrânea', 18900.00),
		('Portugal', '2026-05-10', '2026-05-19', 15, 'Essência Lusitana', 14500.00),
		('França', '2026-09-05', '2026-09-15', 14, 'Caminhos da Alma', 19800.00),
		('Espanha', '2026-06-01', '2026-06-10', 16, 'Tempo de Viver', 16200.00),
		('Suíça', '2026-12-05', '2026-12-13', 12, 'Essência Alpina', 22500.00);

update `ea_viagens`.`pacote` set `vagas` = '17' where (`id_pacote` = '6');
update `ea_viagens`.`pacote` set `vagas` = '12' where (`id_pacote` = '7');
select avg(vl_pacote) as media_preco from pacote;
select COUNT(doc_pf) as total_pf,
COUNT(documento_pj) as total_pj from cliente;


-- cliente
insert into cliente (doc_pf, dt_nascimento, documento_pj, nome, telefone, email)
	values
		('12345678900','1965-03-12',NULL,'Maria Souza','21999991111','maria.souza@email.com'),
		('98765432100','1970-07-25',NULL,'João Pereira','11988882222','joao.pereira@email.com'),
		('45678912300','1962-11-08',NULL,'Ana Oliveira','31977773333','ana.oliveira@email.com'),
		('32165498700','1968-05-19',NULL,'Carlos Mendes','41966664444','carlos.mendes@email.com'),
		('78912345600','1960-09-30',NULL,'Fernanda Lima','51955555555','fernanda.lima@email.com'),

		('15975348601','1967-02-14',NULL,'Roberto Alves','61944446666','roberto.alves@email.com'),
		('75315985202','1963-06-21',NULL,'Patricia Gomes','71933337777','patricia.gomes@email.com'),
		('85245615903','1969-12-10',NULL,'Ricardo Martins','81922228888','ricardo.martins@email.com'),
		('74185296304','1961-01-18',NULL,'Claudia Rocha','85911119999','claudia.rocha@email.com'),
		('36925814705','1966-08-27',NULL,'Eduardo Nunes','91900001010','eduardo.nunes@email.com'),

		('25836914706','1964-04-03',NULL,'Helena Duarte','21988771111','helena.duarte@email.com'),
		('14725836907','1962-09-09',NULL,'Paulo Freitas','11977662222','paulo.freitas@email.com'),
		('36914725808','1965-12-22',NULL,'Luciana Batista','31966553333','luciana.batista@email.com'),
		('95135725809','1968-03-30',NULL,'Marcos Ribeiro','41955444444','marcos.ribeiro@email.com'),
		('75325895110','1960-07-11',NULL,'Sandra Teixeira','51944335555','sandra.teixeira@email.com'),

		('65498732111','1967-10-05',NULL,'Antonio Cardoso','61933226666','antonio.cardoso@email.com'),
		('85274196312','1963-02-28',NULL,'Juliana Pires','71922117777','juliana.pires@email.com'),
		('15985245613','1969-06-16',NULL,'Felipe Andrade','81911008888','felipe.andrade@email.com'),
		('35795185214','1961-11-23',NULL,'Beatriz Farias','85900999999','beatriz.farias@email.com'),
		('95185235715','1966-05-07',NULL,'Renato Lopes','91988880000','renato.lopes@email.com'),

		('25814736916','1964-08-19',NULL,'Cristina Moura','21977771212','cristina.moura@email.com'),
		('14736925817','1962-01-26',NULL,'Luiz Henrique','11966662323','luiz.henrique@email.com'),
		('36925814718','1965-06-14',NULL,'Vanessa Castro','31955553434','vanessa.castro@email.com'),
		('75395125819','1968-09-02',NULL,'Bruno Rezende','41944444545','bruno.rezende@email.com'),
		('85235715920','1960-12-18',NULL,'Carla Monteiro','51933335656','carla.monteiro@email.com'),

		(NULL,NULL,'12345678000190','Turismo Feliz LTDA','2131110001','contato@turismofeliz.com'),
		(NULL,NULL,'98765432000110','Melhor Idade Viagens SA','1132220002','atendimento@melhoridade.com'),
		(NULL,NULL,'45678123000155','Grupo Vida & Viagem','3133330003','contato@vidaviagem.com'),
		(NULL,NULL,'78912345000188','Experiência Sênior Turismo','4134440004','contato@senior.com'),
		(NULL,NULL,'11222333000199','Destino Pleno LTDA','5135550005','contato@destinopleno.com');
   
   
   
 -- pagamentos      
insert into gerenciamento_pg (forma_pg, dt_pg, valor, id_cliente, id_pacote)
	values
		('Pix', '2026-04-01', 6800.00, 1, 1),
		('Boleto', '2026-04-02', 8500.00, 2, 2),
		('Cartão de Crédito - 3x', '2026-04-03', 4200.00, 3, 3),
		('Pix', '2026-04-04', 5600.00, 4, 4),
		('Boleto', '2026-04-05', 5900.00, 5, 5),
		('Cartão de Crédito - 2x', '2026-04-06', 6800.00, 6, 1),
		('Pix', '2026-04-07', 8500.00, 7, 2),
		('Boleto', '2026-04-08', 4200.00, 8, 3),
		('Cartão de Crédito', '2026-04-09', 5600.00, 9, 4),
		('Pix', '2026-04-10', 5900.00, 10, 5),
		('Cartão de Crédito - 5x', '2026-04-11', 18900.00, 11, 6),
		('Boleto', '2026-04-12', 6800.00, 26, 1),
		('Cartão de Crédito - 4x', '2026-04-13', 19800.00, 27, 8),
		('Pix', '2026-04-14', 14500.00, 12, 7),
		('Cartão de Crédito', '2026-04-15', 16200.00, 13, 9),
		('Boleto', '2026-04-16', 22500.00, 14, 10);


-- inserção de clientes na tabela de dados mortos        
select * from cliente where id_cliente in (15, 16, 20, 21, 30);
insert into morto_cliente
select id_cliente, doc_pf, dt_nascimento, documento_pj, nome, telefone, email
from cliente where id_cliente in (15, 16, 20, 21, 30);

delete from cliente where id_cliente in (15, 16, 20, 21, 30);

-- Clientes migrados para o arquivo morto
select * from morto_cliente;

-- Seleção de pacotes que vão acontecer no entre Agosto e setembro de 2026
select * from pacote
where year(dt_inicio) = 2026 and month(dt_inicio) BETWEEN 8 AND 9;
