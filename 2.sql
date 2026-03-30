CREATE TABLE inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);

INSERT INTO inventory (product_name, quantity)
VALUES
('Bàn phím cơ', 15),
('Chuột không dây', 30),
('Màn hình 24 inch', 8),
('Tai nghe gaming', 20),
('USB 64GB', 50);
--Viết một Procedure có tên check_stock(p_id INT, p_qty INT) để:
--Kiểm tra xem sản phẩm có đủ hàng không
--Nếu quantity < p_qty, in ra thông báo lỗi bằng RAISE EXCEPTION ‘Không đủ hàng trong kho’

create or replace procedure check_stock(
	p_id int,
	p_qty int
) language plpgsql
as $$
begin
	if exists(select*from inventory where p_id=product_id and quantity < p_qty ) then
	raise exception 'Sản phẩm không tồn tại trong kho';
	else 	
		raise notice 'Sản phẩm này có đủ hàng trong kho';
	end if;
end; $$;

call check_stock(4,20)