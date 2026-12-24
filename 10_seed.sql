-- Sample data for interfaculty_competition_registration
-- Run after 10_schema.sql, on empty tables.
use interfaculty_competition_registration;
delete from registers;
delete from student;
delete from event;
delete from organizer;
delete from venue;

insert into organizer (organizer_id, name, phone_number) values
('O001', 'Computer Science Club',  '0901000001'),
('O002', 'Debate Society',         '0901000002'),
('O003', 'Mathematics Union',      '0901000003'),
('O004', 'Business Student Board', '0901000004');

insert into venue (venue_id, name, seating_capacity) values
('V001', 'Main Auditorium', 300),
('V002', 'Lecture Hall A',  120),
('V003', 'Computer Lab 1',   40),
('V004', 'Seminar Room 2',   25);

-- Inserted in id order, but start_time order is E005,E007,E002,E001,E004,E006,E003,E008
-- (differs from id order and title order; E007/E002 share a date).
insert into event (event_id, organizer_id, venue_id, title, division, start_time, registration_capacity) values
('E001', 'O001', 'V003', 'Beginner Coding Challenge', 'novice',   '2027-02-03 09:00:00', 5),
('E002', 'O002', 'V002', 'Open Parliamentary Debate', 'open',     '2027-01-18 13:00:00', 12),
('E003', 'O003', 'V004', 'Advanced Math Olympiad',    'advanced', '2027-03-01 08:30:00', 8),
('E004', 'O004', 'V001', 'Startup Pitch Contest',     'novice',   '2027-02-10 14:00:00', 15),
('E005', 'O001', 'V004', 'Capture the Flag',          'open',     '2027-01-12 10:00:00', 4),
('E006', 'O004', 'V002', 'Case Study Competition',    'advanced', '2027-02-24 10:00:00', 6),
('E007', 'O003', 'V002', 'Logic Puzzle Tournament',   'open',     '2027-01-18 09:00:00', 20),
('E008', 'O002', 'V004', 'Public Speaking Basics',    'novice',   '2027-03-12 15:00:00', 10);

insert into student (ID, name, email, dept_name) values
(2001, 'Nguyen Minh Anh',  'anh.nm@example.edu',   'Computer Science'),
(2002, 'Tran Quoc Bao',    'bao.tq@example.edu',   'Mathematics'),
(2003, 'Le Thu Ha',        'ha.lt@example.edu',    'Business'),
(2004, 'Pham Duc Huy',     'huy.pd@example.edu',   'Computer Science'),
(2005, 'Hoang Lan Chi',    'chi.hl@example.edu',   'Law'),
(2006, 'Vu Gia Khanh',     'khanh.vg@example.edu', 'Economics'),
(2007, 'Dang Phuong Linh', 'linh.dp@example.edu',  'Business'),
(2008, 'Bui Tuan Kiet',    'kiet.bt@example.edu',  'Engineering'),
(2009, 'Do Hai Long',      'long.dh@example.edu',  'Computer Science'),
(2010, 'Ngo Bich Ngoc',    'ngoc.nb@example.edu',  'Mathematics'),
(2011, 'Duong Van Nam',    'nam.dv@example.edu',   'Law'),
(2012, 'Ly Thanh Mai',     'mai.lt@example.edu',   'Physics'),
(2013, 'Trinh Cong Phuc',  'phuc.tc@example.edu',  'Engineering'),
(2014, 'Mai Ngoc Quynh',   'quynh.mn@example.edu', 'Economics'),
(2015, 'Cao Xuan Son',     'son.cx@example.edu',   'Physics'),
(2016, 'Dinh Thuy Trang',  'trang.dt@example.edu', 'Computer Science'),
(2017, 'Ha Minh Tri',      'tri.hm@example.edu',   'Business'),    -- no registration rows
(2018, 'Luong Yen Vy',     'vy.ly@example.edu',    'Law'),         -- only cancelled
(2019, 'Phan Anh Tuan',    'tuan.pa@example.edu',  'Mathematics'), -- only cancelled
(2020, 'Vo Khanh Van',     'van.vk@example.edu',   'Economics'),   -- only cancelled
(2021, 'Ta Quang Vinh',    'vinh.tq@example.edu',  'Engineering'), -- no registration rows
(2022, 'Chu Hong Nhung',   'nhung.ch@example.edu', 'Physics');     -- no registration rows

insert into registers (ID, event_id, registration_timestamp, status) values
-- E001 (cap 5): 5 registered = FULL, 1 cancelled
(2001, 'E001', '2026-11-02 08:15:00', 'registered'),
(2002, 'E001', '2026-11-02 09:40:00', 'registered'),
(2003, 'E001', '2026-11-03 10:05:00', 'registered'),
(2004, 'E001', '2026-11-03 14:20:00', 'registered'),
(2006, 'E001', '2026-11-04 11:00:00', 'registered'),
(2013, 'E001', '2026-11-02 07:55:00', 'cancelled'),
-- E002 (cap 12): 10 registered, 1 cancelled
(2001, 'E002', '2026-11-05 08:00:00', 'registered'),
(2002, 'E002', '2026-11-05 09:12:00', 'registered'),
(2003, 'E002', '2026-11-06 10:30:00', 'registered'),
(2005, 'E002', '2026-11-06 16:45:00', 'registered'),
(2006, 'E002', '2026-11-07 09:00:00', 'registered'),
(2007, 'E002', '2026-11-08 13:25:00', 'registered'),
(2008, 'E002', '2026-11-09 15:10:00', 'registered'),
(2010, 'E002', '2026-11-09 17:00:00', 'registered'),
(2012, 'E002', '2026-11-10 08:30:00', 'registered'),
(2013, 'E002', '2026-11-10 09:45:00', 'registered'),
(2016, 'E002', '2026-11-11 10:00:00', 'cancelled'),
-- E003 (cap 8): ONLY cancelled registrations (4 rows, 0 active)
(2015, 'E003', '2026-11-12 11:35:00', 'cancelled'),
(2018, 'E003', '2026-11-13 14:50:00', 'cancelled'),
(2019, 'E003', '2026-11-13 15:05:00', 'cancelled'),
(2020, 'E003', '2026-11-14 09:20:00', 'cancelled'),
-- E004 (cap 15): 12 registered, 1 cancelled
(2001, 'E004', '2026-11-16 08:10:00', 'registered'),
(2002, 'E004', '2026-11-16 12:00:00', 'registered'),
(2004, 'E004', '2026-11-17 09:20:00', 'registered'),
(2005, 'E004', '2026-11-18 10:40:00', 'registered'),
(2007, 'E004', '2026-11-19 13:15:00', 'registered'),
(2009, 'E004', '2026-11-20 16:30:00', 'registered'),
(2010, 'E004', '2026-11-20 17:00:00', 'registered'),
(2011, 'E004', '2026-11-23 08:00:00', 'registered'),
(2012, 'E004', '2026-11-23 08:05:00', 'registered'),
(2014, 'E004', '2026-11-24 09:30:00', 'registered'),
(2015, 'E004', '2026-11-25 10:15:00', 'registered'),
(2016, 'E004', '2026-11-25 11:00:00', 'registered'),
(2013, 'E004', '2026-11-26 12:00:00', 'cancelled'),
-- E005 (cap 4): 4 registered = FULL, 1 cancelled
(2001, 'E005', '2026-12-01 09:00:00', 'registered'),
(2004, 'E005', '2026-12-02 10:10:00', 'registered'),
(2008, 'E005', '2026-12-03 11:20:00', 'registered'),
(2009, 'E005', '2026-12-04 12:30:00', 'registered'),
(2014, 'E005', '2026-12-01 08:50:00', 'cancelled'),
-- E007 (cap 20): exactly 3 registered, 2 cancelled (5 rows)
(2003, 'E007', '2026-12-07 13:40:00', 'registered'),
(2005, 'E007', '2026-12-08 14:50:00', 'registered'),
(2011, 'E007', '2026-12-09 15:55:00', 'registered'),
(2006, 'E007', '2026-12-08 09:10:00', 'cancelled'),
(2019, 'E007', '2026-12-10 10:00:00', 'cancelled');
-- E006 and E008: no registration rows at all
