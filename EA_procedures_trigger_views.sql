use ea_viagens;

call inserir_reserva1('2026-04-15', 'pendente', 100, 2, 2); -- call da procedures
select * from resumo_financeiro_pacote; -- view
select * from resumo_financeiro_pacote where nome_pacote like 'Alma Nordestina'; -- view


-- procedure para inserir dados manualmente na reserva
delimiter $$

create procedure inserir_reserva1(
    in p_dt_reserva date,
    in p_status_ varchar(60),
    in p_id_pacote int,
    in p_id_pg int,
    in p_id_cliente int
)
begin
    if not exists(select 1 from cliente where id_cliente = p_id_cliente) then
        select 'ID do cliente não existe' as mensagem;
    elseif not exists(select 1 from gerenciamento_pg where id_pg = p_id_pg) then
        select 'ID do pagamento não existe' as mensagem;
    elseif not exists(select 1 from pacote where id_pacote = p_id_pacote) then
        select 'ID do pacote não existe' as mensagem;
    else
        insert into reserva (dt_reserva, status_, id_pacote, id_pg, id_cliente)
        values (p_dt_reserva, p_status_, p_id_pacote, p_id_pg, p_id_cliente);
        select 'Reserva inserida com sucesso' as mensagem;
    end if;
end $$

delimiter ;


-- tringger para barrar compras quando não possui mais vagas em um determinado pacote
delimiter $$

create trigger valida_vagas_reserva
before insert on Reserva
for each row 
begin
    declare total_reservas int;
    declare limite_vagas int;
    select vagas into limite_vagas 
    from pacote 
    where id_pacote = new.id_pacote;
    select count(*) into total_reservas 
    from Reserva 
    where id_pacote = new.id_pacote;
    if total_reservas >= limite_vagas then
        signal sqlstate '45000' 
        set message_text = 'Erro: Limite de vagas para este pacote esgotado!';
    end if;
end $$

delimiter ;


-- tringger pra validar o pagamento e verificar qual o cliente pagou
delimiter $$

create trigger validar_pagamento_cliente
before insert on reserva
for each row
begin
    declare cliente_pagamento int;
    if new.id_pg is null then
        signal sqlstate '45000'
        set message_text = 'erro: não é permitido criar reserva sem um id de pagamento.';
    end if;
    select id_cliente into cliente_pagamento 
    from gerenciamento_pg 
    where id_pg = new.id_pg;
    if cliente_pagamento <> new.id_cliente then
        signal sqlstate '45000'
        set message_text = 'erro: o pagamento informado não pertence ao cliente da reserva.';
    end if;
end $$

delimiter ;


-- tringger que confere se o o valor do pagamento é o mesmo valor do pacote e insere na tabela 'gerenciamento_pg'
delimiter $$

create trigger validar_valor_pagamento
before insert on gerenciamento_pg
for each row
begin
    declare valor_do_pacote decimal(10,2);
    select vl_pacote into valor_do_pacote 
    from pacote 
    where id_pacote = new.id_pacote;
    if new.valor <> valor_do_pacote then
        signal sqlstate '45000'
        set message_text = 'erro: o valor do pagamento deve ser igual ao valor do pacote.';
    end if;
end $$

delimiter ;


-- tringger pra conferir se a data adicionada na reserva é futura e observa se a data do pacote também é futura
delimiter $$

create trigger tr_validar_viagem_futura
before insert on reserva
for each row
begin
    declare data_inicio_viagem date;
    select dt_inicio into data_inicio_viagem
    from pacote
    where id_pacote = new.id_pacote;
    if data_inicio_viagem <= curdate() then
        signal sqlstate '45000'
        set message_text = 'erro: não é possível reservar um pacote que já iniciou ou expirou.';
    end if;
    if new.dt_reserva < curdate() then
        signal sqlstate '45000'
        set message_text = 'erro: a data do registro da reserva não pode ser no passado.';
    end if;
end $$

delimiter ;


-- view pra saber quanto já foi arrecadado e se ainda tem vaga 
create view resumo_financeiro_pacote as
select 
    p.id_pacote,
    p.nome_pacote,
    p.destino,
    p.vagas as vagas_totais,
    count(r.id_reserva) as vagas_ocupadas,
    (p.vagas - count(r.id_reserva)) as vagas_disponiveis,
    coalesce(sum(g.valor), 0) as total_arrecadado,
    case 
        when count(r.id_reserva) >= p.vagas then 'esgotado'
        else 'disponível'
    end as status_vagas
from pacote p
left join reserva r on p.id_pacote = r.id_pacote
left join gerenciamento_pg g on p.id_pacote = g.id_pacote
group by p.id_pacote;