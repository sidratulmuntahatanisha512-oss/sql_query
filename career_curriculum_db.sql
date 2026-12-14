CREATE DATABASE IF NOT EXISTS curriculum_career_mapping;
USE curriculum_career_mapping;
-- ---------- Core entities ----------

CREATE TABLE Student (
    Student_ID      INT AUTO_INCREMENT PRIMARY KEY,
    Student_Name    VARCHAR(100) NOT NULL,
    Email           VARCHAR(100) NOT NULL UNIQUE,
    Phone           VARCHAR(20),
    NID             VARCHAR(20) UNIQUE
);

CREATE TABLE Course (
    Course_ID       INT AUTO_INCREMENT PRIMARY KEY,
    Course_Code     VARCHAR(20) NOT NULL UNIQUE,
    Course_Title    VARCHAR(150) NOT NULL,
    Credit_Hours    DECIMAL(3,1) NOT NULL
);

CREATE TABLE Skill (
    Skill_ID        INT AUTO_INCREMENT PRIMARY KEY,
    Skill_Name      VARCHAR(100) NOT NULL UNIQUE,
    Skill_Category  VARCHAR(50),
    Tools           VARCHAR(255)
);

CREATE TABLE Career (
    Career_ID             INT AUTO_INCREMENT PRIMARY KEY,
    Career_Name           VARCHAR(100) NOT NULL,
    Industry              VARCHAR(100),
    Average_Entry_Salary  DECIMAL(12,2),
    Demand_Level          ENUM('Low', 'Medium', 'High')
);

-- ---------- Bridge / associative entities ----------

-- Skills taught in each course (Course 1:M Course_Skill M:1 Skill)
CREATE TABLE Course_Skill (
    Course_Skill_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_ID       INT NOT NULL,
    Skill_ID        INT NOT NULL,
    UNIQUE (Course_ID, Skill_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Skill_ID) REFERENCES Skill(Skill_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Skills required for each career (Career 1:M Career_Skill M:1 Skill)
CREATE TABLE Career_Skill (
    Career_Skill_ID       INT AUTO_INCREMENT PRIMARY KEY,
    Career_ID             INT NOT NULL,
    Skill_ID              INT NOT NULL,
    Required_Proficiency  ENUM('Beginner', 'Intermediate', 'Advanced', 'Expert'),
    Years_Experience      INT,
    UNIQUE (Career_ID, Skill_ID),
    FOREIGN KEY (Career_ID) REFERENCES Career(Career_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Skill_ID) REFERENCES Skill(Skill_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Student course enrollment (Student M:M Course) -- not one of the
-- six named entities in the notes, but required to implement
-- Relation 1 ("Student takes Courses") in a relational schema.
CREATE TABLE Enrollment (
    Student_ID  INT NOT NULL,
    Course_ID   INT NOT NULL,
    PRIMARY KEY (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);