use ea_viagens;
select * from morto_auditoria; 
drop trigger trg_morto_insert;
alter table morto_auditoria modify column id_cliente int;

create table morto_auditoria(
operacao varchar(60),
data_operacao datetime,
id_cliente int, 
doc_pf char(11), 
dt_nascimento date,
documento_pj char(14), 
nome varchar(60), 
telefone char(11), 
email varchar(60),
usuario_operacao varchar(60)
);

DELIMITER $$

CREATE TRIGGER trg_morto_insert
AFTER INSERT ON morto_cliente
FOR EACH ROW
BEGIN
INSERT INTO morto_auditoria (
        operacao, data_operacao,
        id_cliente, doc_pf, dt_nascimento,
        documento_pj, nome, telefone, email, usuario_operacao
)

 VALUES (
'INSERT', NOW(),
NEW.id_cliente, NEW.doc_pf, NEW.dt_nascimento,
NEW.documento_pj, NEW.nome, NEW.telefone, NEW.email, user() 
    );
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_morto_delete
AFTER DELETE ON morto_cliente
FOR EACH ROW
BEGIN
INSERT INTO morto_auditoria (
operacao, data_operacao,
id_cliente, doc_pf, dt_nascimento,
documento_pj, nome, telefone, email, usuario_operacao
 )
VALUES (
'DELETE', NOW(),
OLD.id_cliente, OLD.doc_pf, OLD.dt_nascimento,
OLD.documento_pj, OLD.nome, OLD.telefone, OLD.email, user()
    );
END$$

DELIMITER ;