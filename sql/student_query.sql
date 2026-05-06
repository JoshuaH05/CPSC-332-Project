
-- Below is Student Query A:
SELECT
    s.course_no,
    s.section_no,
    s.classroom,
    s.meeting_days,
    s.begin_time,
    s.end_time,
    COUNT(e.CWID) AS students_enrolled

FROM Section s
LEFT JOIN Enrollment e
    ON s.course_no = e.course_no
    AND s.section_no = e.section_no
WHERE s.course_no = 'CPSC332'
GROUP BY
    s.course_no,
    s.section_no
    s.classroom
    s.meeting_days
    s.begin_time
    s.end_time



-- Below is Student Query B: