INSERT INTO Professor
(ssn, p_name, street, city, p_state, zip_code, area_code, phone_number, sex, title, salary)
VALUES
('111223333', 'Alice Johnson', '100 College Ave', 'Fullerton', 'CA', '92831', '714', '5551111', 'F', 'Professor', 95000.00),
('222334444', 'Brian Smith', '200 State St', 'Fullerton', 'CA', '92831', '714', '5552222', 'M', 'Associate Professor', 85000.00),
('333445555', 'Carla Nguyen', '300 Titan Dr', 'Fullerton', 'CA', '92831', '714', '5553333', 'F', 'Assistant Professor', 78000.00);

INSERT INTO ProfessorDegree
(ssn, degree)
VALUES
('111223333', 'PhD Computer Science'),
('111223333', 'MS Computer Science'),
('222334444', 'PhD Mathematics'),
('333445555', 'PhD Information Systems');

INSERT INTO Department
(dept_no, dept_name, telephone, office_location, chair_ssn)
VALUES
(1, 'Computer Science', '714-555-1000', 'CS Building 101', '111223333'),
(2, 'Mathematics', '714-555-2000', 'MH Building 202', '222334444');

INSERT INTO Course
(course_no, title, textbook, units, dept_no)
VALUES
('CPSC131', 'Data Structures', 'Data Structures in C++', 3, 1),
('CPSC332', 'Database Systems', 'Database System Concepts', 3, 1),
('CPSC351', 'Operating Systems', 'Operating System Concepts', 3, 1),
('MATH150', 'Calculus I', 'Calculus Early Transcendentals', 4, 2);

INSERT INTO Prerequisite
(course_no, prereq_course_no)
VALUES
('CPSC332', 'CPSC131'),
('CPSC351', 'CPSC131');

INSERT INTO Section
(course_no, section_no, classroom, number_of_seats, meeting_days, begin_time, end_time, professor_ssn)
VALUES
('CPSC131', 1, 'CS-101', 35, 'MW', '09:00:00', '10:15:00', '111223333'),
('CPSC131', 2, 'CS-102', 35, 'TTH', '11:00:00', '12:15:00', '333445555'),
('CPSC332', 1, 'CS-201', 30, 'MW', '13:00:00', '14:15:00', '333445555'),
('CPSC332', 2, 'CS-202', 30, 'TTH', '14:30:00', '15:45:00', '111223333'),
('CPSC351', 1, 'CS-301', 25, 'MW', '15:00:00', '16:15:00', '111223333'),
('MATH150', 1, 'MH-101', 40, 'TTH', '08:30:00', '09:45:00', '222334444');

INSERT INTO Student
(CWID, first_name, last_name, student_address, phone_number, major_dept_no)
VALUES
(10000001, 'Daniel', 'Lopez', '10 First St, Fullerton, CA', '714-555-0001', 1),
(10000002, 'Maria', 'Garcia', '20 Second St, Fullerton, CA', '714-555-0002', 1),
(10000003, 'Kevin', 'Tran', '30 Third St, Fullerton, CA', '714-555-0003', 1),
(10000004, 'Sofia', 'Martinez', '40 Fourth St, Fullerton, CA', '714-555-0004', 2),
(10000005, 'Jason', 'Kim', '50 Fifth St, Fullerton, CA', '714-555-0005', 1),
(10000006, 'Emily', 'Chen', '60 Sixth St, Fullerton, CA', '714-555-0006', 2),
(10000007, 'Anthony', 'Rivera', '70 Seventh St, Fullerton, CA', '714-555-0007', 1),
(10000008, 'Nina', 'Patel', '80 Eighth St, Fullerton, CA', '714-555-0008', 2);

INSERT INTO StudentMinor
(CWID, dept_no)
VALUES
(10000001, 2),
(10000004, 1),
(10000006, 1),
(10000008, 1);

INSERT INTO Enrollment
(CWID, course_no, section_no, grade)
VALUES
(10000001, 'CPSC131', 1, 'A'),
(10000002, 'CPSC131', 1, 'B+'),
(10000003, 'CPSC131', 1, 'A-'),
(10000004, 'CPSC131', 1, 'B'),

(10000005, 'CPSC131', 2, 'C+'),
(10000006, 'CPSC131', 2, 'B'),
(10000007, 'CPSC131', 2, 'A'),
(10000008, 'CPSC131', 2, 'B-'),

(10000001, 'CPSC332', 1, 'A'),
(10000002, 'CPSC332', 1, 'A-'),
(10000003, 'CPSC332', 1, 'B+'),
(10000005, 'CPSC332', 1, 'B'),

(10000004, 'CPSC332', 2, 'C'),
(10000006, 'CPSC332', 2, 'B'),
(10000007, 'CPSC332', 2, 'A'),
(10000008, 'CPSC332', 2, 'A-'),

(10000001, 'CPSC351', 1, 'B+'),
(10000003, 'CPSC351', 1, 'A'),
(10000005, 'MATH150', 1, 'B-'),
(10000006, 'MATH150', 1, 'A');