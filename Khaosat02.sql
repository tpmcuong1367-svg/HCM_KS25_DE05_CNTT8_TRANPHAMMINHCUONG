CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE team(
           team_id VARCHAR(100) PRIMARY KEY,
           team_name VARCHAR(100) NOT NULL,
           nation VARCHAR(50),
           proprietor VARCHAR(50),
           year_establishment INT
); 


CREATE TABLE player(
       player_id VARCHAR(100) PRIMARY KEY,
       fullname VARCHAR(100) NOT NULL,
       nickname VARCHAR(100) NOT NULL UNIQUE,
       playing_position TEXT NOT NULL,
       salary DECIMAL(18, 2),
       team_id VARCHAR(100) NOT NULL,
       FOREIGN KEY (team_id) REFERENCES team(team_id)
);

CREATE TABLE matchs(
       matchs_id VARCHAR(100) PRIMARY KEY,
       start_time DATETIME,
       score VARCHAR(50)
);

CREATE TABLE match_statistic(
	    matchs_id VARCHAR(100),
        player_id VARCHAR(100),
        kills INT DEFAULT 0,
        deaths INT DEFAULT 0,
        assists INT DEFAULT 0,
        PRIMARY KEY(matchs_id, player_id),
        FOREIGN KEY (matchs_id) REFERENCES matchs(matchs_id),
        FOREIGN KEY (player_id) REFERENCES player(player_id)
);

ALTER TABLE matchs ADD prize DECIMAL(18, 2);

ALTER TABLE team RENAME COLUMN nation TO area;

-- DROP TABLE match_statistic;
-- DROP TABLE matchs;

INSERT INTO Team 
VALUES ('T1', 'T1', 'Korea', 'Joe Marsh', 2004),
	   ('GAM', 'GAM Esports', 'Vietnam', 'TK Nguyen', 2017),
	   ('GEN', 'Gen.G', 'Korea', 'Kevin Chou', 2017),
	   ('VKE', 'Vikings Esports', 'Vietnam', 'SofM', 2024),
	   ('JDG', 'JD Gaming', 'China', 'JD.com', 2017);
       
INSERT INTO Player 
VALUES  ('P1', 'Lee Sang-hyeok', 'Faker', 'Mid', 200000000, 'T1'),
		('P2', 'Do Duy Khanh', 'Levi', 'Jungler', 80000000, 'GAM'),
		('P3', 'Jeong Ji-hoon', 'Chovy', 'Mid', 150000000, 'GEN'),
		('P4', 'Tran VAN A', 'Kiaya', 'Top', 60000000, 'GAM'),
		('P5', 'Choi Woo-je', 'Zeus', 'Top', 120000000, 'T1');
        
INSERT INTO matchs
VALUES  ('MS_001', '2024-05-01 18:00:00', '2-0', 100000000),
		('MS_002', '2024-05-02 19:00:00', '1-2', 150000000),
		('MS_003', '2024-05-03 15:00:00', '3-0', 500000000),
		('MS_004', '2024-05-04 18:00:00', '2-1', 200000000),
		('MS_007', '2024-05-05 19:00:00', '0-2', 100000000);
        
INSERT INTO match_statistic 
VALUES ('MS_001', 'P1', 5, 1, 10),
	   ('MS_001', 'P5', 3, 2, 8),
	   ('MS_007', 'P2', 7, 3, 5),
	   ('MS_007', 'P4', 4, 4, 6),
	   ('MS_003', 'P3', 12, 0, 5);
       
 

UPDATE player SET salary = salary * 1.2
WHERE playing_position = 'Jungler';

DELETE FROM team
WHERE proprietor IS NULL;

SELECT * 
FROM player 
WHERE salary BETWEEN 50000000 AND 150000000;

SELECT * 
FROM matchs 
WHERE matchs_id = 'MS_007';

SELECT nickname, playing_position
FROM player
WHERE team_id IN (SELECT team_id FROM Team WHERE area = 'Vietnam');