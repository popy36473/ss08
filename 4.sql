CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC,
    discount_percent INT
);
INSERT INTO products (name, price, discount_percent) VALUES
('Laptop Dell', 20000000, 10),
('IPhone 15', 25000000, 15),
('Tai nghe Sony', 3000000, 20),
('Bàn phím cơ', 1500000, 55),
('Chuột Logitech', 800000, 5);	

select *from products


--Viết Procedure calculate_discount(p_id INT, OUT p_final_price NUMERIC) để:
--Lấy price và discount_percent của sản phẩm
--Tính giá sau giảm:
 --p_final_price = price - (price * discount_percent / 100)
--Nếu phần trăm giảm giá > 50, thì giới hạn chỉ còn 50%
create procedure caculate_discount(
	p_id INT,
	OUT p_final_price NUMERIC
) language plpgsql
as $$
DECLARE 
		v_price numeric;
		v_discount_percent int;
begin
	select price,discount_percent into v_price,v_discount_percent
	from products where id = p_id;
	if not found then raise exception 'Không tìm thấy sản phẩm có id = %',p_id;
		end if;
	if v_discount_percent > 50 then v_discount_percent := 50; end if;
	p_final_price := v_price -  (v_price * v_discount_percent / 100);

	update products
	set price = p_final_price
	where id = p_id;
end; $$;
call caculate_discount(1,NULL)
