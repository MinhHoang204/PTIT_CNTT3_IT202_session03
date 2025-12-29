CREATE TABLE Score (
    student_id INT,
    subject_id INT,
    mid_score DECIMAL(3,1) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(3,1) CHECK (final_score BETWEEN 0 AND 10),

    -- Mỗi sinh viên chỉ có 1 bảng điểm cho mỗi môn
    PRIMARY KEY (student_id, subject_id),

    -- Khóa ngoại
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.5, 7.0),
(2, 1, 8.0, 8.5),
(2, 3, 7.0, 9.0);

UPDATE Score
SET final_score = 8.2
WHERE student_id = 1
  AND subject_id = 2;

SELECT * FROM Score;

SELECT *
FROM Score
WHERE final_score >= 8;