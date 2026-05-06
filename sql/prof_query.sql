
-- Below is Prof Query A from the project instruction:
SELECT 
    c.title,
    s.classroom,
    s.meeting_days,
    s.begin_time,
    s.end_time
FROM Professor p
Join Section s
    ON p.ssn = s.professor_ssn
Join Course c
    ON s.course_no = c.course_no
WHERE p.ssn = '111223333';

-- Below is Prof Query B from the project instruction: