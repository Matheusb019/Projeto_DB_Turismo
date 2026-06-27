use ea_viagem;

-- perfil fianceiro
create role 'financeiro';
grant select on ea_viagens.gerenciamento_pg to 'financeiro';
grant select on ea_viagens.vw_resumo_financeiro_pacote to 'financeiro';
create user 'jose_financeiro'@'localhost' identified by 'senha_123';
grant 'financeiro' to 'jose_financeiro'@'localhost';
set default role 'financeiro' to 'jose_financeiro'@'localhost';
flush privileges;

-- perfil adm
create role 'adm';
grant select, insert, update on ea_viagens.cliente to 'adm';
grant select, insert, update on ea_viagens.pacote to 'adm';
grant select, insert, update on ea_viagens.reserva to 'adm';
grant execute on procedure ea_viagens.inserir_reserva1 to 'adm';
create user 'alice_adm'@'localhost' identified by 'senha_456';
grant 'adm' to 'alice_adm'@'localhost';
set default role 'adm' to 'alice_adm'@'localhost';
flush privileges;

CREATE USER 'ger_comercial'@'localhost'
IDENTIFIED BY 'GerComercial@357';
GRANT ALL PRIVILEGES
ON ea_viagens.*
TO 'ger_comercial'@'localhost';


CREATE USER 'atendente'@'localhost'
IDENTIFIED BY 'Atendente@246';
GRANT SELECT
ON ea_viagens.*
TO 'atendente'@'localhost';
GRANT INSERT
ON ea_viagens.reserva
TO 'atendente'@'localhost';