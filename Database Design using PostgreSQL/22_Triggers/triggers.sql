-- Triggers

CREATE TABLE players(
	player_id SERIAL PRIMARY KEY,
	name VARCHAR(100)
)

CREATE TABLE players_audit(
	player_audit_id SERIAL PRIMARY KEY,
	player_id INT NOT NULL,
	name VARCHAR(100) NOT NULL,
	edit_date TIMESTAMP NOT NULL
)


CREATE OR REPLACE FUNCTION fn_players_name_changes_log()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
	BEGIN
		IF NEW.name <> OLD.name THEN
			INSERT INTO players_audit
				(player_id , name , edit_date)
			VALUES
				(OLD.player_id , OLD.name , NOW());
		END IF;

		RETURN NEW;
	END;
$$


CREATE OR REPLACE TRIGGER trg_players_name_changes
BEFORE UPDATE 
ON players
FOR EACH ROW 
EXECUTE PROCEDURE fn_players_name_changes_log();


SELECT * FROM players

INSERT INTO players
	(name)
VALUES
	('Raj'),
	('Pratham')

SELECT * FROM players_audit

UPDATE players
SET name = 'Ansh'
WHERE player_id = 1

