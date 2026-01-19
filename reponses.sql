-- Afficher le nom complet de l’étudiant et l’intitulé de sa formation.
SELECT CONCAT(first_name, ' ', last_name) as FullName, Course.name FROM Student INNER JOIN Course on Student.course_id=Course.id;

-- Lister les étudiants inscrits en "Data Analyst".
SELECT * FROM Student INNER JOIN Course ON Student.course_id=Course.id WHERE Course.name="Data Analyst";

-- Lister les examens avec le prénom, nom de l’étudiant, le nom du cours, la note et la date.
SELECT first_name, last_name, Course.name, score, exam_date FROM Student INNER JOIN Exam ON Student.id=Exam.student_id INNER JOIN Course ON Exam.course_id=Course.id;

-- Afficher tous les étudiants avec leur formation, y compris ceux sans formation.
SELECT CONCAT(first_name, ' ', last_name) as FullName,Course.name FROM Student LEFT JOIN Course ON Student.course_id=Course.id;

-- Afficher les étudiants sans formation (champ NULL).
SELECT CONCAT(first_name, ' ', last_name) as FullName, Course.name FROM Student LEFT JOIN Course ON Student.course_id=Course.id WHERE Course.name is NULL;

-- Afficher tous les étudiants avec leurs examens, même s’ils n’en ont pas passé.
SELECT CONCAT(first_name, ' ', last_name) as FullName, Exam.exam_date FROM Student LEFT JOIN Exam on Student.id=Exam.student_id;

-- Afficher toutes les formations même si aucun étudiant n'y est inscrit.
SELECT * FROM Student RIGHT JOIN Course ON Student.course_id=Course.id ;
SELECT * FROM Course LEFT JOIN Student ON Student.course_id=Course.id ;

-- Afficher les examens associés à un cours, y compris les cours sans examens (si possible).
SELECT * FROM Exam RIGHT JOIN Course ON Course.id=Exam.course_id;
SELECT * FROM Course LEFT JOIN Exam on Course.id=Exam.course_id;

-- Lister toutes les combinaisons étudiant-formation même sans correspondance.
SELECT * FROM Student LEFT JOIN Course on Student.course_id=Course.id
UNION
SELECT * FROM Student RIGHT JOIN Course on Student.course_id=Course.id;

-- Lister tous les examens et étudiants, même si l'un des deux est manquant.
SELECT * FROM Student LEFT JOIN Exam on Student.id=Exam.student_id
UNION
SELECT * FROM Student RIGHT JOIN Exam on Student.id=Exam.student_id;

-- Trouver les paires d’étudiants nés la même année.
SELECT CONCAT(S1.first_name, ' ', S1.last_name) as FullName1, 
    CONCAT(S2.first_name, ' ', S2.last_name) as FullName2, 
    S1.birth_year as BD1,  
    S2.birth_year as BD2  
    FROM Student S1, Student S2 
    WHERE S1.birth_year=S2.birth_year;

-- Associer chaque étudiant à ceux qui sont plus âgés qu’eux.
SELECT CONCAT(S1.first_name, ' ', S1.last_name) as FullName1, 
    CONCAT(S2.first_name, ' ', S2.last_name) as FullName2, 
    S1.birth_year as BD1,  
    S2.birth_year as BD2  
    FROM Student S1, Student S2 
    WHERE S1.birth_year>S2.birth_year 
    ORDER BY FullName1, BD2;

-- Générer toutes les combinaisons possibles entre étudiants et types d’examen ('Écrit', 'Oral', 'Projet').
SELECT CONCAT(first_name, ' ', last_name) as FullName, birth_year, 
registration_year, exam_type, score, exam_date FROM Student CROSS JOIN Exam ORDER BY FullName;

-- Compter le nombre de lignes produites par ce CROSS JOIN.
SELECT COUNT(*) FROM Student CROSS JOIN Exam;

-- Afficher la moyenne des notes par étudiant.
SELECT CONCAT(first_name, ' ', last_name) as FullName, AVG(score) as NoteMoyenne FROM Student LEFT JOIN Exam on Student.id=Exam.student_id GROUP BY Student.id;

-- Afficher la note maximale obtenue par cours.
SELECT Course.name, MAX(score) FROM Exam INNER JOIN Course on Exam.course_id=Course.id GROUP BY course_id;

-- Lister les étudiants ayant obtenu une note supérieure à 15 à au moins un examen.
SELECT Student.id as StudentId, CONCAT(first_name, ' ', last_name) as FullName, MIN(score) FROM Student INNER JOIN Exam on Student.id=Exam.student_id  WHERE score>=15 GROUP BY Student.id;