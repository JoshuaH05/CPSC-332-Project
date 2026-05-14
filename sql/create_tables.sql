CREATE TABLE Professor (
    ssn CHAR(9) PRIMARY KEY,
    p_name VARCHAR(100) NOT NULL,
    street VARCHAR(100),
    city VARCHAR(50),
    p_state CHAR(2),
    zip_code VARCHAR(10),
    area_code CHAR(3),
    phone_number CHAR(7),
    sex CHAR(1),
    title VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE ProfessorDegree (
    ssn CHAR(9), 
    degree VARCHAR(100),

    PRIMARY KEY(ssn, degree),
    FOREIGN Key(ssn) REFERENCES Professor(ssn)

);

CREATE TABLE Department (
    dept_no INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    office_location VARCHAR(100),

    chair_ssn CHAR(9),
    FOREIGN KEY(chair_ssn) REFERENCES Professor(ssn)
);

CREATE TABLE Course (
    course_no VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    textbook VARCHAR(100),
    units INT,

    dept_no INT,
    FOREIGN KEY(dept_no) REFERENCES Department(dept_no)
);
CREATE TABLE Prerequisite (
    course_no VARCHAR(10),
    prereq_course_no VARCHAR(10),

    PRIMARY KEY(course_no, prereq_course_no),

    FOREIGN KEY(course_no) REFERENCES Course(course_no),
    FOREIGN KEY(prereq_course_no) REFERENCES Course(course_no)
);

CREATE TABLE Section (
    course_no VARCHAR(10),
    section_no INT,
    classroom VARCHAR(50),
    number_of_seats INT,
    meeting_days VARCHAR(20),
    begin_time TIME,
    end_time TIME,
    professor_ssn CHAR(9) NOT NULL,

    PRIMARY KEY(course_no, section_no),
    FOREIGN KEY(course_no) REFERENCES Course(course_no),
    FOREIGN KEY(professor_ssn) REFERENCES Professor(ssn)
);
CREATE TABLE Student (
    CWID INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    student_address VARCHAR(100),
    phone_number VARCHAR(20),
    major_dept_no INT,

    FOREIGN KEY(major_dept_no) REFERENCES Department(dept_no)
);
CREATE TABLE StudentMinor (
    CWID INT,
    dept_no INT,

    PRIMARY KEY(CWID, dept_no),
    FOREIGN Key(CWID) REFERENCES Student(CWID),
    FOREIGN Key(dept_no) REFERENCES Department(dept_no)
);

CREATE TABLE Enrollment (
    CWID INT,
    course_no VARCHAR(10),
    section_no INT,
    grade VARCHAR(2),

    PRIMARY KEY(CWID, course_no, section_no),
    FOREIGN KEY(CWID) REFERENCES Student(CWID),
    FOREIGN KEY(course_no, section_no) REFERENCES Section(course_no, section_no)
);