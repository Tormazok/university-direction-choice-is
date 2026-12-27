CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(50) NOT NULL DEFAULT 'applicant',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON users(email);

CREATE TABLE applicant_profiles (
  user_id INT PRIMARY KEY REFERENCES users(id),
  full_name VARCHAR(255),
  interests_json JSONB
);

CREATE TABLE exam_results (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id),
  subject VARCHAR(100) NOT NULL,
  score INT NOT NULL,
  year INT NOT NULL
);

CREATE INDEX idx_exam_results_user_id ON exam_results(user_id);

CREATE TABLE faculties (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT
);

CREATE TABLE directions (
  id SERIAL PRIMARY KEY,
  faculty_id INT NOT NULL REFERENCES faculties(id),
  code VARCHAR(50) NOT NULL,
  name VARCHAR(255) NOT NULL,
  pass_score INT NOT NULL,
  quota INT
);

CREATE INDEX idx_directions_quota ON directions(quota);

CREATE TABLE recommendations (
  id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(id),
  direction_id INT NOT NULL REFERENCES directions(id),
  match_score FLOAT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_recommendations_user_id ON recommendations(user_id);
CREATE INDEX idx_recommendations_direction_id ON recommendations(direction_id);

CREATE TABLE favorites (
  user_id INT NOT NULL REFERENCES users(id),
  direction_id INT NOT NULL REFERENCES directions(id),
  PRIMARY KEY (user_id, direction_id)
);
