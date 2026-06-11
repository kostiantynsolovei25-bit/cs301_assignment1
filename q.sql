WITH joining_everything AS (
	SELECT
	dept.dept_name
	,stu.student_id, stu.first_name, stu.last_name, stu.gpa
	,cour.course_id
	,prof.first_name as prof_first_name, prof.last_name as prof_last_name
	FROM assignment1.students as stu
	JOIN assignment1.enrollments as enr ON enr.student_id = stu.student_id
	JOIN assignment1.courses as cour ON cour.course_id = enr.course_id
	JOIN assignment1.professors as prof ON prof.prof_id = cour.prof_id
	JOIN assignment1.departments as dept ON dept.dept_id = cour.dept_id
	WHERE dept.building = 'A'
)
SELECT dept_name, student_id, first_name, last_name, gpa, prof_first_name, prof_last_name,
COUNT(course_id) as courses_taken
FROM joining_everything
GROUP BY dept_name, student_id, first_name, last_name, gpa, prof_first_name, prof_last_name
HAVING COUNT(course_id) >= 2 
ORDER BY gpa DESC;