create table inventory(
	product_id serial primary key,
	product_name varchar(100),
	quantity int
);

insert into inventory (product_name, quantity) values
('Laptop', 10),
('Mouse', 5),
('Keyboard', 2);

create or replace procedure check_stock(
    in p_id int,
    in p_qty int
)
language plpgsql
as $$
declare
    current_qty int;
begin
    -- Lấy số lượng tồn kho
    select quantity
    into current_qty
    from inventory
    where product_id = p_id;

    -- Kiểm tra đủ hàng không
    if current_qty < p_qty then
        raise exception 'Không đủ hàng trong kho';
    end if;

    -- Nếu đủ hàng
    raise notice 'Đủ hàng, có thể bán';
end;
$$;

-- Trường hợp đủ hàng
call check_stock(1, 5);

-- Trường hợp không đủ hàng
call check_stock(3, 5);