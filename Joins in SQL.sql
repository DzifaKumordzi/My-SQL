SELECT*
FROM parents_large;

SELECT*
FROM students_large;

-- inner join --
SELECT parents_large.parent_name,parents_large.email, students_large.first_name,students_large.last_name,students_large.class
FROM parents_large
INNER JOIN	students_large ON parents_large.parent_id = students_large.parent_id;

-- inner join with ALIAS --
SELECT P.parent_name,P.email, S.first_name AS Student_first_name,S.last_name AS Student_last_name,S.class
FROM parents_large AS P
INNER JOIN	students_large AS S ON P.parent_id = S.parent_id;

-- LEFT JOIN --
SELECT P.parent_name,P.email, S.first_name AS Student_first_name,S.last_name AS Student_last_name,S.class
FROM students_large AS S 
LEFT JOIN parents_large AS P ON P.parent_id = S.parent_id;

 SELECT S.first_name AS Student_first_name,S.last_name AS Student_last_name,S.class, P.parent_name,P.email
FROM students_large AS S 
LEFT JOIN parents_large AS P ON P.parent_id = S.parent_id;

-- RIGHT JOIN --
 SELECT S.first_name,S.class, P.parent_name
FROM students_large AS S 
RIGHT JOIN parents_large AS P ON P.parent_id = S.parent_id;

-- OUTER JOIN --
SELECT S.first_name,S.last_name,S.class, P.parent_name,P.email
FROM students_large AS S
LEFT OUTER JOIN	parents_large AS P ON S.parent_id = P.parent_id;

-- CROSS JOIN --
SELECT S.first_name, P.parent_name
FROM students_large AS S
CROSS JOIN	parents_large AS P;