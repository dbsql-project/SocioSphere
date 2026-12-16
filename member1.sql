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
  FOREIGN KEY (poll_id) REFERENCES polls(id)
  ON DELETE CASCADE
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

CREATE TABLE community_signups (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  target_id   VARCHAR(50) NOT NULL,
  user_id     VARCHAR(50) NOT NULL,
  user_name   VARCHAR(100),
  joined_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (target_id, user_id),
  FOREIGN KEY (target_id) REFERENCES clubs(id)
  ON DELETE CASCADE
);

INSERT INTO polls
(id, colony_id, question, options, votes, author, expires_at)
VALUES
(
  'poll-1',
  'colony-gandhi',
  'Which area needs a new park bench most urgently?',
  '["Main entrance gate", "Children''s play area", "Jogging track corner", "Near the pond"]',
  '[0, 2, 0, 1]',
  'Welfare Committee',
  DATE_ADD(NOW(), INTERVAL 5 DAY)
),
(
  'poll-2',
  'colony-gandhi',
  'When should the weekly community meeting be held?',
  '["Saturday morning", "Sunday evening", "Weekday (6 PM)", "Online only"]',
  '[1, 0, 0, 0]',
  'Resident Association',
  DATE_ADD(NOW(), INTERVAL 3 DAY)
),
(
  'poll-3',
  'colony-gandhi',
  'Which new facility would you most like added to the community?',
  '["Co-working space", "Indoor gym", "Yoga/meditation room", "Mini library"]',
  '[0, 1, 0, 0]',
  'Facilities Board',
  DATE_ADD(NOW(), INTERVAL 10 DAY)
);

INSERT INTO poll_votes
(poll_id, option_index, user_id)
VALUES
  ('poll-1', 1, 'gc-res-1'),
  ('poll-1', 1, 'gc-res-2'),
  ('poll-1', 3, 'gc-res-3'),
  ('poll-2', 0, 'gc-res-1'),
  ('poll-3', 1, 'gc-res-2');

INSERT INTO clubs
(id, colony_id, name, description, tag, meeting_day, member_count)
VALUES
(
  'club-1', 'colony-gandhi', 'Book Club',
  'Weekly reads & literary discussions. Meet every Sunday at 10 AM.',
  'Cultural', 'Sundays', 2
),
(
  'club-2', 'colony-gandhi', 'Music Circle',
  'Jam sessions, karaoke nights, and music appreciation events.',
  'Arts', 'Fridays', 0
),
(
  'club-3', 'colony-gandhi', 'Green Warriors',
  'Gardening drives, composting & eco-friendly community living.',
  'Eco', 'Saturdays', 1
),
(
  'club-4', 'colony-gandhi', 'Fitness Squad',
  'Morning jogs, yoga & strength training for all fitness levels.',
  'Health', 'Daily', 2
),
(
  'club-5', 'colony-gandhi', 'Art & Craft',
  'Painting, pottery & DIY workshops open to all residents.',
  'Creative', 'Thursdays', 1
),
(
  'club-6', 'colony-gandhi', 'Kids'' Corner',
  'Fun activities, story time & play dates for children 2-12.',
  'Kids', 'Weekends', 0
);

INSERT INTO community_signups
(target_id, user_id, user_name)
VALUES
  ('club-1', 'gc-res-1', NULL),
  ('club-1', 'gc-res-4', NULL),
  ('club-3', 'gc-res-2', NULL),
  ('club-4', 'gc-res-1', NULL),
  ('club-4', 'gc-res-3', NULL),
  ('club-5', 'gc-res-2', NULL);
