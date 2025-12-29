CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,

    -- Khóa chính kết hợp (không cho đăng ký trùng môn)
    PRIMARY KEY (student_id, subject_id),

    -- Khóa ngoại liên kết Student
    FOREIGN KEY (student_id) REFERENCES Student(student_id),

    -- Khóa ngoại liên kết Subject
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(1, 1, '2025-29-12'),
(1, 2, '2025-29-12'),
(2, 1, '2025-30-12'),
(2, 3, '2025-30-12');

SELECT * FROM Enrollment;
SELECT *
FROM Enrollment
WHERE student_id = 1;
