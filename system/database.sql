CREATE DATABASE zppsu_ols;
USE zppsu_ols;

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    pin VARCHAR(10) NOT NULL,
    full_name VARCHAR(100),
    course VARCHAR(100),
    section VARCHAR(50)
);

CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    pin VARCHAR(10) NOT NULL,
    full_name VARCHAR(100),
    department VARCHAR(100)
);

-- Sample Accounts
INSERT INTO students (student_id, password, pin, full_name, course, section)
VALUES ('2025-001', 'student123', '1234', 'Juan Dela Cruz', 'BSIT', 'A1');

INSERT INTO teachers (username, password, pin, full_name, department)
VALUES ('teacher1', 'teach123', '5678', 'Mr. Santos', 'Information Technology');


CREATE TABLE announcements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT,
    title VARCHAR(255),
    message TEXT,
    date_posted TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE grades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50),
    subject VARCHAR(100),
    grade DECIMAL(5,2),
    teacher_id INT,
    date_recorded TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- For course enrollment
CREATE TABLE student_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    instructor VARCHAR(100),
    schedule VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- For progress tracking
CREATE TABLE student_progress (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL,
    course_name VARCHAR(100),
    progress_percent INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    status ENUM('Pending','Completed') DEFAULT 'Pending'
);

INSERT INTO tasks (student_id, title, description, due_date)
VALUES
('2025-001', 'Submit Project 1', 'Finish and submit your programming project.', '2025-11-05'),
('2025-001', 'Prepare for Midterm Exam', 'Review all lecture notes for IT101.', '2025-11-10');


CREATE TABLE messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id VARCHAR(50),
    receiver_id VARCHAR(50),
    message TEXT,
    sender_type ENUM('student', 'teacher'),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO messages (sender_id, receiver_id, message, sender_type)
VALUES
('2025-001', 'teacher1', 'Good morning sir!', 'student'),
('teacher1', '2025-001', 'Good morning! How can I help you?', 'teacher');

CREATE TABLE quizzes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE quiz_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id INT NOT NULL,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255),
    option_b VARCHAR(255),
    option_c VARCHAR(255),
    option_d VARCHAR(255),
    correct_answer CHAR(1),
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id)
);


CREATE TABLE quiz_attempts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50),
    quiz_id INT,
    score DECIMAL(5,2),
    date_taken TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE scores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    quiz_id INT NOT NULL,
    score INT NOT NULL,
    total_score INT NOT NULL,
    date_taken DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
);


CREATE TABLE quiz_results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(50) NOT NULL,
    quiz_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    date_taken TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id)
);


CREATE TABLE messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id VARCHAR(50),
    receiver_id VARCHAR(50),
    sender_type ENUM('student','teacher'),
    message TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE lessons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    file_path VARCHAR(255) NOT NULL,
    file_type VARCHAR(50),
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


--PAST AFTER PASTING THE TABLES ON TOP--

INSERT INTO quiz_questions 
(quiz_id, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES
(1, 'What is 2 + 2?', '3', '4', '5', '6', 'B'),
(1, 'What is 10 ÷ 2?', '2', '5', '10', '20', 'B'),
(1, 'What is 5 × 3?', '8', '10', '15', '20', 'C'),
(1, 'What is 9 - 4?', '3', '4', '5', '6', 'C'),
(1, 'What is 6 + 7?', '11', '12', '13', '14', 'C');

INSERT INTO quiz_questions 
(quiz_id, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES
(2, 'What planet is known as the Red Planet?', 'Earth', 'Mars', 'Jupiter', 'Saturn', 'B'),
(2, 'What is H2O?', 'Oxygen', 'Hydrogen', 'Water', 'Carbon Dioxide', 'C');



INSERT INTO quiz_questions 
(quiz_id, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES
(2, 'What planet is known as the Red Planet?', 'Earth', 'Mars', 'Jupiter', 'Saturn', 'B'),
(2, 'What gas do humans need to breathe?', 'Carbon Dioxide', 'Oxygen', 'Nitrogen', 'Hydrogen', 'B'),
(2, 'Water boils at what temperature (°C)?', '50', '90', '100', '120', 'C'),
(2, 'What organ pumps blood through the body?', 'Brain', 'Heart', 'Lungs', 'Liver', 'B'),
(2, 'Which part of the plant makes food?', 'Roots', 'Stem', 'Leaves', 'Flowers', 'C'),
(2, 'What planet is closest to the Sun?', 'Mercury', 'Venus', 'Earth', 'Mars', 'A'),
(2, 'What is the largest organ of the human body?', 'Heart', 'Liver', 'Skin', 'Brain', 'C'),
(2, 'Which gas do plants absorb for photosynthesis?', 'Carbon Dioxide', 'Oxygen', 'Nitrogen', 'Hydrogen', 'A'),
(2, 'How many bones are in the adult human body?', '206', '210', '180', '250', 'A'),
(2, 'What is H2O?', 'Hydrogen', 'Oxygen', 'Water', 'Carbon Dioxide', 'C');


INSERT INTO quiz_questions 
(quiz_id, question_text, option_a, option_b, option_c, option_d, correct_answer)
VALUES
(3, 'Choose the correct sentence.', 'He go to school.', 'He goes to school.', 'He going to school.', 'He gone to school.', 'B'),
(3, 'What is the plural of “child”?', 'Childs', 'Childes', 'Children', 'Childrens', 'C'),
(3, 'Which word is an adjective?', 'Run', 'Blue', 'Quickly', 'Happily', 'B'),
(3, 'Select the correct article: ___ apple a day keeps the doctor away.', 'A', 'An', 'The', 'No article', 'B'),
(3, 'Identify the verb: She sings beautifully.', 'She', 'Sings', 'Beautifully', 'None', 'B'),
(3, 'What is the past tense of “write”?', 'Writed', 'Wrote', 'Written', 'Writing', 'B'),
(3, 'Which is a synonym for “happy”?', 'Sad', 'Glad', 'Angry', 'Bored', 'B'),
(3, 'Choose the correct form: They ___ watching a movie.', 'is', 'are', 'was', 'be', 'B'),
(3, 'Which is a conjunction?', 'Because', 'Quickly', 'Beautiful', 'He', 'A'),
(3, 'Identify the noun: The dog barked loudly.', 'The', 'Barked', 'Dog', 'Loudly', 'C');
