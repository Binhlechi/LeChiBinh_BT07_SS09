-- Tạo bảng Customers
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Tạo bảng Orders
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customers(customer_id),
    amount NUMERIC(15,2),
    order_date TIMESTAMP DEFAULT NOW()
);

-- Insert dữ liệu khách hàng mẫu
INSERT INTO Customers (name, email) VALUES
('Nguyễn Văn An', 'nguyenvanan@gmail.com'),
('Trần Thị Bình', 'tranthib@gmail.com'),
('Lê Văn Cường', 'levanc@gmail.com'),
('Phạm Thị Dung', 'phamthid@gmail.com'),
('Hoàng Văn Em', 'hoangvane@gmail.com');

-- Insert dữ liệu đơn hàng mẫu
INSERT INTO Orders (customer_id, amount) VALUES
(1, 5000000),
(2, 3000000),
(1, 7000000),
(3, 2000000);
Create or replace procedure add_order(
	p_customer_id int,
	p_amount numeric
)
language plpgsql
as
$$
Declare
	v_customer_name varchar;
	v_order_id int;
Begin
	Select name into v_customer_name
	from Customers
	where customer_id = p_customer_id;
	if not found then
	raise exception 'Khách hàng ID % không tồn tại', p_customer_id;
	end if;
	insert into Orders(customer_id, amount) values (p_customer_id, p_amount)
	returning order_id into v_order_id;
	RAISE NOTICE 'Thêm đơn hàng thành công!';
    RAISE NOTICE 'Mã đơn hàng: %', v_order_id;
    RAISE NOTICE 'Khách hàng: % (ID: %)', v_customer_name, p_customer_id;
    RAISE NOTICE 'Số tiền: %', p_amount;
End;
$$;
CALL add_order(1, 8000000);
CALL add_order(999, 5000000);