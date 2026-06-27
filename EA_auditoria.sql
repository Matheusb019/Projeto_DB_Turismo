use ea_viagens;
select * from ea_auditoria;


-- Criar a parte de auditoria dos processos.
CREATE TABLE ea_auditoria (
id INT AUTO_INCREMENT PRIMARY KEY,
usuario VARCHAR(50),
acao VARCHAR(50),
data_alteracao DATETIME
);
delimiter $$

CREATE TRIGGER auditoria_update
AFTER UPDATE ON cliente
FOR EACH ROW
INSERT INTO ea_auditoria
(usuario, acao, data_alteracao)
VALUES (USER(), 'UPDATE', NOW()
);
end$$

delimiter ;

delimiter $$

CREATE TRIGGER auditoria_update_pacote
AFTER UPDATE ON pacote
FOR EACH ROW
INSERT INTO ea_auditoria
(usuario, acao, data_alteracao)
VALUES (USER(), 'UPDATE', NOW()
);
end$$

delimiter ;

delimiter $$

CREATE TRIGGER auditoria_update_reserva
AFTER UPDATE ON reserva
FOR EACH ROW
INSERT INTO ea_auditoria
(usuario, acao, data_alteracao)
VALUES (USER(), 'UPDATE', NOW());

CREATE TRIGGER auditoria_update_financeiro
AFTER UPDATE ON gerenciamento_pg
FOR EACH ROW
INSERT INTO ea_auditoria
(usuario, acao, data_alteracao)
VALUES (USER(), 'UPDATE', NOW()
);
end$$ 

delimiter ;