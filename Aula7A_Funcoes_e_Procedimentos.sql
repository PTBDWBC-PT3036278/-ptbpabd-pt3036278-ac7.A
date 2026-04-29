/*Aluno: Diego Francischette Blanco - PT3036278*/


/*Questão 1 - Procedimento para filtrar com base no conceito do parâmetro de entrada*/

CREATE PROCEDURE dbo.student_grade_points @grade_param VARCHAR(2)
AS
    SET NOCOUNT ON;

    SELECT 
        s.name AS [Nome do estudante],
        s.dept_name AS [Departamento do estudante],
        c.title AS [Título do curso],
        c.dept_name AS [Departamento do curso],
        t.semester AS [Semestre do curso],
        t.year AS [Ano do curso],
        t.grade AS [Pontuação alfanumérica],
        CASE 
            WHEN t.grade = 'A+' THEN 4.0
	        WHEN t.grade = 'A'  THEN 3.7
	        WHEN t.grade = 'A-' THEN 3.4
	        WHEN t.grade = 'B+' THEN 3.1
	        WHEN t.grade = 'B'  THEN 2.7
	        WHEN t.grade = 'B-' THEN 2.4
	        WHEN t.grade = 'C+' THEN 2.1
	        WHEN t.grade = 'C'  THEN 1.7
	        WHEN t.grade = 'C-' THEN 1.3
            ELSE 0.0 
        END AS [Pontuação numérica]
    FROM 
        dbo.student s
    INNER JOIN 
        dbo.takes t ON s.ID = t.ID
    INNER JOIN 
        dbo.course c ON t.course_id = c.course_id
    WHERE 
        t.grade = @grade_param;
    
    
/*Questão 2 - Função para retornar Instrutor com base no nome no parâmetro de entrada*/
    
CREATE FUNCTION dbo.return_instructor_location (@instructor_name VARCHAR(50))
RETURNS TABLE  
AS
RETURN (
    SELECT 
        i.name AS [Nome do instrutor],
        c.title AS [Curso ministrado],
        s.semester AS [Semestre do curso],
        s.year AS [Ano do curso],
        s.building AS [Prédio],
        s.room_number AS [Número da sala]
    FROM 
        dbo.instructor i
    INNER JOIN 
        dbo.teaches t ON i.ID = t.ID
    INNER JOIN 
        dbo.course c ON t.course_id = c.course_id
    INNER JOIN 
        dbo.section s ON t.course_id = s.course_id 
                      AND t.sec_id = s.sec_id 
                      AND t.semester = s.semester 
                      AND t.year = s.year
    WHERE 
        i.name = @instructor_name
);

SELECT * FROM dbo.return_instructor_location('Gustafsson');
