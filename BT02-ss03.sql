CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(1, 'Nguyễn Văn An', '2002-05-12', 'an.nguyen@gmail.com'),
(2, 'Trần Thị Bình', '2001-11-20', 'binh.tran@gmail.com'),
(3, 'Lê Hoàng Cường', '2003-02-08', 'cuong.le@gmail.com'),
(5, 'Phạm Minh Đức', '2002-07-30', 'duc.pham@gmail.com');

-- Cập nhật email cho sinh viên cụ thể (student_id = 1)
UPDATE Student
SET email = 'an.nguyen_new@gmail.com'
WHERE student_id = 1;

-- Cập nhật email cho sinh viên có student_id = 3
UPDATE Student
SET email = 'cuong.le_new@gmail.com'
WHERE student_id = 3;

-- Cập nhật ngày sinh cho sinh viên có student_id = 2
UPDATE Student
SET date_of_birth = '2001-10-18'
WHERE student_id = 2;

DELETE FROM Student
WHERE student_id = 5;

-- Lấy ra toàn bộ danh sách sinh viên
SELECT * FROM Student;

-- Lấy ra mã sinh viên và họ tên
SELECT student_id, full_name
FROM Student;