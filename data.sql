INSERT INTO Course (id, name, level) VALUES
(1, 'Développement Web', 'Bac+2'),
(2, 'Data Analyst', 'Bac+3'),
(3, 'Cybersécurité', 'Bac+3'),
(4, 'Intelligence Artificielle', 'Master');

INSERT INTO Student (id, first_name, last_name, birth_year, registration_year, course_id) VALUES
(1, 'Sofia', 'Martin', 2000, 2023, 1),
(2, 'Ali', 'Kacem', 1999, 2023, 2),
(3, 'Julie', 'Durand', 2001, 2022, 3),
(4, 'Karim', 'Belaid', 2000, 2023, NULL),
(5, 'Emma', 'Rossi', 1998, 2021, 4),
(6, 'Tom', 'Lemoine', 2002, 2023, 2),
(7, 'Ines', 'Ndiaye', 2001, 2022, NULL);

INSERT INTO Exam (id, student_id, course_id, score, exam_type, exam_date) VALUES
(1, 1, 1, 15.5, 'Projet', '2024-01-15'),
(2, 2, 2, 13.0, 'Écrit', '2024-02-10'),
(3, 2, 2, 16.0, 'Oral', '2024-02-18'),
(4, 3, 3, 14.0, 'Écrit', '2024-01-20'),
(5, 5, 4, 17.5, 'Mémoire', '2024-03-01'),
(6, 6, 2, 10.5, 'Écrit', '2024-02-10'),
(7, 1, 1, 18.0, 'Oral', '2024-01-30');