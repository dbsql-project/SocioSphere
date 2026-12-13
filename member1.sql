CREATE DATABASE IF NOT EXISTS sociosphere;
USE sociosphere;

CREATE TABLE polls (
  id         VARCHAR(50) PRIMARY KEY,
  colony_id  VARCHAR(50) NOT NULL,
  question   TEXT NOT NULL,
  options    JSON NOT NULL,
  votes      JSON NOT NULL,
  author     VARCHAR(100) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  expires_at DATETIME NOT NULL
);

CREATE TABLE poll_votes (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  poll_id      VARCHAR(50) NOT NULL,
  option_index INT NOT NULL,
  user_id      VARCHAR(50) NOT NULL,
  voted_at     DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (poll_id, user_id),
  FOREIGN KEY (poll_id) REFERENCES polls(id) ON DELETE CASCADE
);

CREATE TABLE clubs (
  id           VARCHAR(50) PRIMARY KEY,
  colony_id    VARCHAR(50) NOT NULL,
  name         VARCHAR(100) NOT NULL,
  description  TEXT NOT NULL,
  tag          VARCHAR(40) NOT NULL,
  meeting_day  VARCHAR(40) NOT NULL,
  member_count INT DEFAULT 0
);

CREATE TABLE events (
  id               VARCHAR(50) PRIMARY KEY,
  colony_id        VARCHAR(50) NOT NULL,
  title            VARCHAR(200) NOT NULL,
  description      TEXT NOT NULL,
  organizer        VARCHAR(120) NOT NULL,
  event_date       DATETIME NOT NULL,
  registered_count INT DEFAULT 0
);

CREATE TABLE community_signups (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  signup_type ENUM('club', 'event') NOT NULL,
  target_id   VARCHAR(50) NOT NULL,
  user_id     VARCHAR(50) NOT NULL,
  user_name   VARCHAR(100),
  joined_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (signup_type, target_id, user_id)
);

INSERT INTO polls (id, colony_id, question, options, votes, author, expires_at) VALUES
  ('poll-1', 'colony-gandhi', 'Which area needs a new park bench most urgently?', '["Main entrance gate", "Children''s play area", "Jogging track corner", "Near the pond"]', '[12, 29, 9, 19]', 'Welfare Committee', DATE_ADD(NOW(), INTERVAL 5 DAY)),
  ('poll-2', 'colony-gandhi', 'When should the weekly community meeting be held?', '["Saturday morning", "Sunday evening", "Weekday (6 PM)", "Online only"]', '[35, 19, 22, 11]', 'Resident Association', DATE_ADD(NOW(), INTERVAL 3 DAY)),
  ('poll-3', 'colony-gandhi', 'Which new facility would you most like added to the community?', '["Co-working space", "Indoor gym", "Yoga/meditation room", "Mini library"]', '[8, 42, 16, 29]', 'Facilities Board', DATE_ADD(NOW(), INTERVAL 10 DAY));

INSERT INTO poll_votes (poll_id, option_index, user_id) VALUES
  ('poll-1', 1, 'gc-res-1'),
  ('poll-1', 1, 'gc-res-2'),
  ('poll-1', 3, 'gc-res-3'),
  ('poll-2', 0, 'gc-res-1'),
  ('poll-3', 1, 'gc-res-2');

INSERT INTO clubs (id, colony_id, name, description, tag, meeting_day, member_count) VALUES
  ('club-1', 'colony-gandhi', 'Book Club',      'Weekly reads & literary discussions. Meet every Sunday at 10 AM.', 'Cultural', 'Sundays',   14),
  ('club-2', 'colony-gandhi', 'Music Circle',   'Jam sessions, karaoke nights, and music appreciation events.',   'Arts',     'Fridays',   9),
  ('club-3', 'colony-gandhi', 'Green Warriors', 'Gardening drives, composting & eco-friendly community living.',  'Eco',      'Saturdays', 22),
  ('club-4', 'colony-gandhi', 'Fitness Squad',  'Morning jogs, yoga & strength training for all fitness levels.', 'Health',   'Daily',     31),
  ('club-5', 'colony-gandhi', 'Art & Craft',    'Painting, pottery & DIY workshops open to all residents.',      'Creative', 'Thursdays', 17),
  ('club-6', 'colony-gandhi', 'Kids'' Corner',  'Fun activities, story time & play dates for children 2-12.',    'Kids',     'Weekends',  26);

INSERT INTO events (id, colony_id, title, description, organizer, event_date, registered_count) VALUES
  ('ann-2', 'colony-gandhi', 'Community Wellness & Yoga Marathon in Main Park', 'Sunrise yoga & wellness session in Gandhi Colony Central Lawn. Herbal drinks and breakfast provided!', 'Gandhi Colony Cultural Committee', '2026-09-04 08:30:00', 2),
  ('evt-2', 'colony-gandhi', 'Holi Milan & Spring Carnival', 'Annual colony celebration with cultural performances and community lunch at the Open Amphitheatre.', 'Gandhi Colony Welfare Association', DATE_ADD(NOW(), INTERVAL 7 DAY), 2),
  ('evt-3', 'colony-gandhi', 'Winter Terrace Gardening Workshop', 'Hands-on session on home composting and terrace planters led by Green Warriors Club.', 'Green Warriors Club', DATE_ADD(NOW(), INTERVAL 12 DAY), 1);

INSERT INTO community_signups (signup_type, target_id, user_id, user_name) VALUES
  ('club',  'club-1', 'gc-res-1', NULL),
  ('club',  'club-1', 'gc-res-4', NULL),
  ('club',  'club-3', 'gc-res-2', NULL),
  ('club',  'club-4', 'gc-res-1', NULL),
  ('club',  'club-4', 'gc-res-3', NULL),
  ('club',  'club-5', 'gc-res-2', NULL),
  ('event', 'ann-2',  'gc-res-1', 'Aarav Sharma'),
  ('event', 'ann-2',  'gc-res-2', 'Priya Patel'),
  ('event', 'evt-2',  'gc-res-1', 'Aarav Sharma'),
  ('event', 'evt-2',  'gc-res-3', 'Rohan Mehta'),
  ('event', 'evt-3',  'gc-res-2', 'Priya Patel');