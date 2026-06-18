-- health_logs table DDL
CREATE TABLE health_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    log_date DATE NOT NULL,
    sleep_hours REAL NOT NULL,
    steps INTEGER NOT NULL,
    mood_score INTEGER NOT NULL CHECK(mood_score >= 1 AND mood_score <= 10),
    risk_level TEXT
);

-- Seed data for health_logs
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-21', 5.2, 2040, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-22', 8.3, 8477, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-23', 9.0, 6792, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-24', 7.6, 8205, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-25', 8.1, 9125, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-26', 9.3, 8623, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-27', 7.1, 9296, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-28', 4.8, 3138, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-29', 9.6, 6231, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-30', 7.2, 8720, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-03-31', 10.0, 6935, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-01', 9.6, 9661, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-02', 9.8, 8177, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-03', 7.9, 8955, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-04', 7.9, 8283, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-05', 8.1, 7263, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-06', 8.7, 8913, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-07', 9.4, 8085, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-08', 5.1, 1771, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-09', 5.0, 3253, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-10', 7.1, 9953, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-11', 9.7, 9943, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-12', 9.9, 7178, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-13', 7.8, 7784, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-14', 7.7, 6609, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-15', 10.0, 6511, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-16', 9.6, 7138, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-17', 9.0, 8925, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-18', 4.6, 2877, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-19', 5.3, 2531, 4, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-20', 8.1, 7186, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-21', 8.9, 9705, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-22', 4.6, 2500, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-23', 4.7, 2540, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-24', 9.3, 9138, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-25', 9.3, 8782, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-26', 9.4, 9838, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-27', 9.5, 9764, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-28', 8.3, 8996, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-29', 9.3, 9890, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-04-30', 9.6, 7910, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-01', 8.8, 9316, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-02', 7.4, 8398, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-03', 4.4, 2217, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-04', 8.6, 8002, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-05', 7.6, 8340, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-06', 8.0, 6199, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-07', 10.0, 6861, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-08', 5.1, 3192, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-09', 7.8, 6991, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-10', 7.4, 6698, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-11', 8.9, 8678, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-12', 8.4, 6209, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-13', 7.1, 6987, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-14', 5.4, 2537, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-15', 5.1, 1308, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-16', 4.5, 1084, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-17', 8.0, 9530, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-18', 8.0, 6000, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-19', 4.6, 1896, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-20', 8.5, 6068, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-21', 4.1, 1270, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-22', 9.9, 6741, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-23', 4.5, 2422, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-24', 8.9, 7652, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-25', 7.4, 7939, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-26', 5.0, 1062, 3, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-27', 5.4, 2620, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-28', 8.3, 7206, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-29', 5.4, 3192, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-30', 5.5, 1648, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-05-31', 7.3, 9990, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-01', 9.6, 9765, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-02', 9.5, 6780, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-03', 7.3, 6801, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-04', 7.9, 7444, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-05', 9.5, 9528, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-06', 7.4, 8515, 7, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-07', 8.6, 8108, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-08', 4.1, 2689, 2, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-09', 5.5, 1606, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-10', 7.5, 9042, 8, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-11', 8.7, 7924, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-12', 9.5, 6162, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-13', 5.3, 2822, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-14', 4.8, 1774, 4, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-15', 9.3, 7220, 9, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-16', 8.5, 7199, 6, '低');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-17', 4.6, 3440, 1, '高');
INSERT INTO health_logs (log_date, sleep_hours, steps, mood_score, risk_level) VALUES ('2026-06-18', 8.1, 6477, 6, '低');