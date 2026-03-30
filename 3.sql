CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);

INSERT INTO employees (emp_name, job_level, salary)
VALUES
('An', 1, 10000),
('Bình', 2, 12000),
('Chi', 3, 15000),
('Dũng', 1, 9000);


--Tạo Procedure adjust_salary(p_emp_id INT, OUT p_new_salary NUMERIC) để:
--Nhận emp_id của nhân viên
--Cập nhật lương theo quy tắc trên
--Trả về p_new_salary (lương mới) sau khi cập nhật

create or replace procedure adjust_salary(
	p_emp_id int,
	out p_new_salary numeric
)language plpgsql
as $$
	declare 
		v_job_level int;
		v_salary numeric;
begin
	SELECT job_level , salary
	INTO v_job_level, v_salary
	FROM employees
	WHERE emp_id = p_emp_id;

	if not found then raise exception 'Không tìm thấy nhận viên nào id:%',p_emp_id;
	end if;

	if v_job_level = 1 then
		p_new_salary := v_salary * 1.05;
	elsif v_job_level = 2 then
		p_new_salary := v_salary * 1.10;
	elsif v_job_level = 3 then
		p_new_salary := v_salary * 1.15;
	else 
		raise exception 'Job level % không hợp lệ ',v_job_level;
	end if;
end ; $$;

call adjust_salary(1,NULL)