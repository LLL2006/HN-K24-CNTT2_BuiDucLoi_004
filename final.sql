create database final;
use final;

-- Thiết kế bảng
-- Bảng 1: Readers (Độc giả)
create table readers(
	reader_id int primary key,
    full_name varchar(25),
    email varchar(25) unique,
    phone_number char(10) unique,
    created_at date default (curdate())
);

-- Bảng 2: Membership_Details (Chi tiết thẻ thành viên)
create table Membership_Details(
	card_number varchar(10) primary key,
    reader_id int,
    rank_member enum('Standard', 'VIP'),
    expiry_date date,
    citizen_id char(10) unique,
    foreign key (reader_id) references readers(reader_id)
);

  -- Bảng 3: Categories (Danh mục sách)
create table categories(
	category_id int primary key,
    category_name varchar(25),
    description varchar(255)
);

-- Bảng 4: Books (Sách) 
create table Books(
	book_id int primary key,
    title varchar(50),
    author varchar(50),
    category_id int,
    date_completed date,
    price decimal(10,2) check(price > 0),
    stock_quantity int check(stock_quantity >= 0),
	foreign key (category_id) references categories(category_id)
);

-- Bảng 5: Loan_Records (Hồ sơ mượn trả)
create table Loan_Records(
	loan_id int primary key,
    reader_id int,
    book_id int,
    borrow_date date not null,
    due_date date not null,
    return_date date,
    foreign key (reader_id) references readers(reader_id),
    foreign key (book_id) references books(book_id)
);

-- 2. DML (15 điểm): Viết Script chèn dữ liệu:
insert into Readers(reader_id, full_name, email, phone_number, created_at) values
(1,	'Nguyen Van A',	'anv@gmail.com', '901234567', '2022-1-15'),
(2,	'Tran Thi B', 'btt@gmail.com',	'912345678', '2022-5-20'),
(3, 'Le Van C', 'cle@yahoo.com', '922334455', '2023-10-2'),
(4, 'Pham Minh D', 'dpham@hotmail.com',	'933445566', '2023-5-11'),
(5, 'Hoang Anh E','ehoang@gmail.com', '944556677', '2024-1-12');

insert into Membership_Details(card_number, reader_id, rank_member, expiry_date, citizen_id) values
('CARD-001', 1,	'Standard', '2025-1-15', '123456789'),
('CARD-002', 2,	'VIP', '2025-5-20', '234567890'),
('CARD-003', 3,	'Standard', '2024-2-10', '345678901'),
('CARD-004', 4,	'VIP', '2025-11-5', '456789012'),
('CARD-005', 5,	'Standard',	'2026-1-12', '567890123');

insert into Categories(category_id, category_name, description) values
(1,	'IT', 'Sách về công nghệ thông tin và lập trình'),
(2,	'Kinh Te',	'Sách kinh doanh, tài chính, khởi nghiệp'),
(3,	'Van Hoc',	'Tiểu thuyết, truyện ngắn, thơ'),
(4,	'Ngoai Ngu', 'Sách học tiếng Anh, Nhật, Hàn'),
(5,	'Lich Su',	'Sách nghiên cứu lịch sử, văn hóa');

insert into books(book_id, title, author, category_id, price, stock_quantity) values
(1,	'Clean Code',	'Robert C. Martin',	1,	450000,	10),
(2,	'Dac Nhan Tam',	'Dale Carnegie',	2,	150000,	50),
(3,	'Harry Potter 1',	'J.K. Rowling',	3,	250000,	5),
(4,	'IELTS Reading',	'Cambridge',	4,	180000,	0),
(5,	'Dai Viet Su Ky',	'Le Van Huu',	5,	300000,	20);

insert into Loan_Records(loan_id, reader_id, book_id, borrow_date, due_date, return_date) values
(101,	1,	1,	'2023-11-15',	'2023-11-22',	'2023-11-20'),
(102,	2,	2,	'2023-12-1',	'2023-12-8',	'2023-12-5'),
(103,	1,	3,	'2024-1-10',	'2024-1-17',	NULL),
(104,	3,	4,	'2023-5-20',	'2023-5-27',	NULL),
(105,	4,	1,	'2024-1-18',	'2024-1-25',	NULL);

-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN
-- Câu 1 (5đ): Viết câu lệnh lấy ra danh sách các cuốn sách (book_id, title, price) thuộc danh mục 'IT' và có giá bán lớn hơn 200.000 VNĐ.
select book_id, title, price from books b
join categories c on b.category_id = c.category_id
where category_name = 'IT' and price > 200000;

-- Câu 2 (5đ): Lấy ra thông tin độc giả (reader_id, full_name, email) đã đăng ký tài khoản trong năm 2022 và có địa chỉ Email thuộc tên miền '@gmail.com'.
select reader_id, full_name, email from readers 
where year(created_at) = 2022 and email like '%@gmail.com';

-- Câu 3 (5đ): Hiển thị danh sách 5 cuốn sách có giá trị cao nhất, sắp xếp theo thứ tự giảm dần. Yêu cầu sử dụng LIMIT và OFFSET để bỏ qua 2 cuốn sách đắt nhất đầu tiên (lấy từ cuốn thứ 3 đến thứ 7)
select * from books
order by price desc 
limit 5
offset 2;

-- PHẦN 3: TRUY VẤN DỮ LIỆU NÂNG CAO
-- Câu 1 (6đ): Viết truy vấn để hiển thị các thông tin gômg: Mã phiếu, Tên độc giả, Tên sách, Ngày mượn, Ngày trả. Chỉ hiển thị các đơn mượn chưa trả sách
select l.loan_id, r.full_name, b.title, l.borrow_date, l.due_date from Loan_Records l
join readers r on l.reader_id = r.reader_id
join books b on l.book_id = b.book_id
where return_date is null;

-- Câu 2 (7đ): Tính tổng số lượng sách đang tồn kho (stock_quantity) của từng danh mục (category_name). Chỉ hiển thị những danh mục có tổng tồn kho lớn hơn 10.
select sum(stock_quantity) as total_stock, c.category_name from books b
join categories c on b.category_id = c.category_id
group by category_name
having sum(stock_quantity) > 10;
-- Đg sai
-- Câu 3 (7đ): Tìm ra thông tin độc giả (full_name) có hạng thẻ là 'VIP' nhưng chưa từng mượn cuốn sách nào có giá trị lớn hơn 300.000 VNĐ.
select r.full_name from readers r
join membership_details m on r.reader_id = m.reader_id
where m.rank_member = 'VIP'
    and r.reader_id not in (select l.reader_id from loan_records l 
    join books b on l.book_id = b.book_id 
    where b.price > 300000);

-- PHẦN 4: INDEX VÀ VIEW (10 ĐIỂM)
-- Câu 1 (5đ): Tạo một Composite Index đặt tên là idx_loan_dates trên bảng Loan_Records bao gồm hai cột: borrow_date và return_date để tăng tốc độ truy vấn lịch sử mượn
create index idx_lona_dates on Loan_Records(borrow_date, return_date);

-- Câu 2 (5đ): Tạo một View tên là vw_overdue_loans hiển thị: Mã phiếu, Tên độc giả, Tên sách, Ngày mượn, Ngày dự kiến trả. View này chỉ chứa các bản ghi mà ngày hiện tại (CURDATE) đã vượt quá ngày dự kiến trả và sách chưa được trả
create view vw_overdue_loans as
select l.loan_id, r.full_name, b.title, l.borrow_date, l.due_date
from Loan_Records l
join readers r on l.reader_id = r.reader_id
join books b on l.book_id = b.book_id
where curdate() > date(due_date) and return_date is null;

-- PHẦN 5: TRIGGER (10 ĐIỂM)
-- Câu 1 (5đ): Viết Trigger trg_after_loan_insert. Khi một phiếu mượn mới được thêm vào bảng Loan_Records, hãy tự động trừ số lượng tồn kho (stock_quantity) của cuốn sách tương ứng trong bảng Books đi 1 đơn vị.
delimiter //
create trigger trg_after_loan_insert 
after insert on Loan_Records
for each row
begin
	update Books
    set stock_quantity = stock_quantity - 1
    where book_id = new.book_id;
end //
delimiter ;

-- Câu 2 (5đ): Viết Trigger trg_prevent_delete_active_reader. Ngăn chặn việc xóa thông tin độc giả trong bảng Readers nếu độc giả đó vẫn còn sách đang mượn (tức là tồn tại bản ghi trong Loan_Records mà return_date là NULL). Gợi ý: Sử dụng SIGNAL SQLSTATE.
delimiter //
create trigger trg_prevent_delete_active_reader 
before delete on readers
for each row
begin
	if(reader_id in (select reader_id from Loan_Records where return_date is null)) then
		signal sqlstate '45000' set message_text = 'Độc giả này vẫn còn sách đang mượn';
	end if;
end //
delimiter ;

-- PHẦN 6: STORED PROCEDURE (20 ĐIỂM)
-- - Câu 1 (10đ): Viết Procedure sp_check_availability nhận vào Mã sách (p_book_id). Procedure trả về thông báo qua tham số OUT p_message:
  -- 'Hết hàng' nếu tồn kho = 0.
  -- 'Sắp hết' nếu 0 < tồn kho <= 5.
  -- 'Còn hàng' nếu tồn kho > 5.
delimiter //
create procedure sp_check_availability(in p_book_id int, out p_message text)
begin
	declare v_stock int;
    select stock_quantity into v_stock from books where book_id = p_book_id;
    if v_stock = 0 then
		signal sqlstate '45000' set message_text = 'hết hàng';
	elseif v_stock > 0 and v_stock <= 5 then
		signal sqlstate '45000' set message_text = 'Sắp hết';
	elseif v_stock > 5 then
		signal sqlstate '45000' set message_text = 'Còn hàng';
	end if;
end //
delimiter ;

-- Câu 2 (10đ): Viết Procedure sp_return_book_transaction để xử lý trả sách an toàn với Transaction:
  -- Input: p_loan_id.
  -- B1: Bắt đầu giao dịch (START TRANSACTION).
  -- B2: Kiểm tra xem phiếu mượn này đã được trả chưa. Nếu return_date không NULL, Rollback và báo lỗi "Sách đã trả rồi".
  -- B3: Cập nhật ngày trả (return_date) là ngày hiện tại trong bảng Loan_Records.
  -- B4: Cộng lại số lượng tồn kho (stock_quantity) lên 1 trong bảng Books (dựa vào book_id lấy từ phiếu mượn).
  -- B5: COMMIT nếu thành công. ROLLBACK nếu có lỗi xảy ra.
delimiter //
create procedure sp_return_book_transaction(in p_loan_id int)
begin
	declare exit handler for sqlexception rollback;
	start transaction;
	if not exists (select 1 from Loan_Records where return_date is null) then
		signal sqlstate '45000' set message_text = 'sách đã trả rồi';
	end if;
    
    update Loan_Records
    set return_date = (curdate())
    where loan_id = p_loan_id;
    
    update Books
    set stock_quantity = stock_quantity + 1
    where book_id = (select book_id from Loan_Records where loan_id = p_loan_id);
    commit;
end //
delimiter ;