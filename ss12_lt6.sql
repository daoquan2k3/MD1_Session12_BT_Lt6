create table ss12_lt6.accounts
(
    account_id   serial primary key,
    account_name varchar(50),
    balance      numeric
);

insert into ss12_lt6.accounts (account_name, balance)
values ('Quan', 10000000.00),
       ('Thu', 200000000.00);

create or replace procedure ss12_lt6.bank_accounts(
    acc_from_id int,
    acc_to_id int,
    acc_amount numeric
)
    language plpgsql
as
$$
declare
    v_balacne numeric;
begin
    begin
        select balance into v_balacne from ss12_lt6.accounts where account_id = acc_from_id;
        if v_balacne < acc_amount then
            raise exception 'Không đủ tiền';
        end if;

        update ss12_lt6.accounts
        set balance = balance = acc_amount
        where account_id = acc_from_id;

        update ss12_lt6.accounts
        set balance = balance + acc_amount
        where account_id = acc_to_id;
    EXCEPTION
        WHEN OTHERS THEN
            rollback ;
    end;
end;
$$;

CALL ss12_lt6.bank_accounts(1, 2, 3000000.00);