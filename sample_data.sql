-- Sample Data for College Event Management System

-- Insert Users
INSERT INTO users (username, email, password, full_name, role, phone) VALUES
('admin1', 'admin@college.edu', 'hashed_password_1', 'Admin User', 'admin', '9876543210'),
('organizer1', 'organizer@college.edu', 'hashed_password_2', 'John Organizer', 'organizer', '9876543211'),
('student1', 'student1@college.edu', 'hashed_password_3', 'Alice Johnson', 'student', '9876543212'),
('student2', 'student2@college.edu', 'hashed_password_4', 'Bob Smith', 'student', '9876543213'),
('student3', 'student3@college.edu', 'hashed_password_5', 'Carol Davis', 'student', '9876543214'),
('student4', 'student4@college.edu', 'hashed_password_6', 'David Brown', 'student', '9876543215');

-- Insert Events
INSERT INTO events (event_name, description, event_date, event_time, location, category, organizer_id, max_capacity, status) VALUES
('Technical Workshop: Web Development', 'Learn modern web development practices and frameworks', '2026-06-20', '10:00:00', 'Auditorium A', 'workshop', 2, 100, 'upcoming'),
('Annual Sports Day', 'Inter-college sports competition featuring various games', '2026-07-05', '08:00:00', 'Sports Ground', 'sports', 2, 500, 'upcoming'),
('Cultural Fest 2026', 'Celebration of diverse cultures with music, dance, and food', '2026-07-15', '18:00:00', 'Main Campus', 'cultural', 2, 300, 'upcoming'),
('Data Science Seminar', 'Introduction to AI and Machine Learning', '2026-06-25', '14:00:00', 'Room 201', 'seminar', 2, 80, 'upcoming'),
('Career Orientation Program', 'Interaction with industry professionals', '2026-07-01', '10:00:00', 'Auditorium B', 'career', 2, 200, 'upcoming');

-- Insert Registrations
INSERT INTO registrations (user_id, event_id, status) VALUES
(3, 1, 'registered'),
(4, 1, 'registered'),
(5, 1, 'registered'),
(3, 2, 'registered'),
(4, 2, 'registered'),
(5, 2, 'registered'),
(6, 2, 'registered'),
(3, 3, 'registered'),
(4, 3, 'attended'),
(5, 4, 'registered'),
(6, 4, 'registered'),
(3, 5, 'registered'),
(4, 5, 'registered');

-- Insert Feedback
INSERT INTO feedback (event_id, user_id, rating, comments) VALUES
(2, 4, 5, 'Excellent organization and great participation!'),
(2, 5, 4, 'Good event, could have better arrangements'),
(3, 4, 5, 'Loved the cultural performances!');

-- Insert Announcements
INSERT INTO announcements (event_id, title, content, created_by) VALUES
(1, 'Event Reminder', 'Please bring your laptops for the workshop', 2),
(1, 'Update: Venue Changed', 'Workshop has been moved to Auditorium B', 2),
(2, 'Registration Open', 'Sports Day registration is now open for all students', 2),
(5, 'Special Guest', 'CEO of TechCorp will be joining the orientation program', 2);