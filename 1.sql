CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL
);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price)
VALUES
	(1, 'Laptop Dell', 2, 15000000),
(1, 'Chuot Logitech', 1, 350000),
(2, 'Ban phim Co', 1, 1200000),
(2, 'Tai nghe Sony', 2, 890000),
(3, 'Man hinh Samsung', 1, 4200000);


--Viết một Stored Procedure có tên calculate_order_total(order_id_input INT, OUT total NUMERIC)
--Tham số order_id_input: mã đơn hàng cần tính
--Tham số total: tổng giá trị đơn hàng

create or replace procedure caculate_order_total(
	order_id_input int,
	out total numeric
)language plpgsql
as $$
begin
	total := (select sum(quantity * unit_price) from order_detail where order_id = order_id_input);
end; $$;

call caculate_order_total(1,NULL);	


