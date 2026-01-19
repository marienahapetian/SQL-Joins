-- Afficher les étudiants les plus jeunes
SELECT * FROM Student WHERE birth_year = (SELECT MAX(birth_year) FROM Student);

-- Afficher la moyenne générale des examens pour chaque étudiant
SELECT CONCAT(first_name, ' ', last_name) as Student, (SELECT AVG(score) FROM Exam) as AVGNote FROM Student;

SELECT CONCAT(first_name, ' ', last_name), AVG(score) FROM Student 
LEFT JOIN Exam ON Student.id=Exam.student_id GROUP BY Student.id;

-- Afficher les étudiants ayant obtenu la meilleure note dans le cours Développement Web.
SELECT CONCAT(first_name, ' ', last_name) as Student, score, Course.name FROM Student 
INNER JOIN Exam ON Student.id=Exam.student_id 
INNER JOIN Course on Exam.course_id=Course.id 
WHERE score = (select max(score) from exam inner join course on course.id=exam.course_id where name='Développement Web')
AND Course.name='Développement Web';