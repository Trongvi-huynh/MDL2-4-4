CREATE DATABASE MDL2_4_4;

USE MDL2_4_4;

CREATE TABLE students(
student_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR (50) NOT NULL,
birth_date DATE,
gender VARCHAR(10),
email VARCHAR(100)
);

INSERT INTO students (student_id, full_name, birth_date, gender, email)
VALUES 
(1, 'Nguyễn Văn An', '2003-05-15', 'Nam', 'an.nguyen@email.com'),
(2, 'Trần Thị Bích', '2004-02-20', 'Nữ', 'bich.tran@email.com'),
(3, 'Lê Hoàng Cường', '2003-11-10', 'Nam', NULL), -- 1 Sinh viên không có email
(4, 'Phạm Minh Dũng', '2004-08-25', 'Nam', 'dung.pham@email.com'),
(5, 'Hoàng Thu Thảo', '2003-01-30', 'Nữ', 'thao.hoang@email.com');

-- sinh viên chưa có email
SELECT * FROM students 
WHERE email IS NULL;

-- sinh viên đã có email
SELECT * FROM students 
WHERE email IS NOT NULL;

-- họ tên bắt đầu vs Ng

SELECT * FROM students 
WHERE full_name LIKE 'Ng%';

-- sinh viên kp giới tính Nam
SELECT * FROM students 
WHERE gender <> 'Nam';



