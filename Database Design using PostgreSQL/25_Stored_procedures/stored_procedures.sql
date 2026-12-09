CREATE TABLE t_accounts(
	recid SERIAL PRIMARY KEY,
	name VARCHAR(50) NOT NULL ,
	balance DEC(15 , 2) NOT NULL
)

INSERT INTO t_accounts
	(name , balance)
VALUES
	('Akash' , 200),
	('Rohit' , 200)

SELECT * FROM t_accounts

-- procedural language postgreSQL
-- 

CREATE OR REPLACE PROCEDURE pr_send_money(sender INT , receiver INT , amount DEC ) -- 100
LANGUAGE plpgsql  
AS $$
	BEGIN
		-- Akash -> 200
		UPDATE t_accounts
		SET balance = balance - amount -- 200 - 100 => 100
		WHERE recid = sender;

		UPDATE t_accounts
		SET balance = balance + amount
		WHERE recid = receiver;

		COMMIT;
	END;
$$

CALL pr_send_money(1 , 2 , 100)

SELECT * FROM t_accounts;


DROP PROCEDURE pr_send_money(sender INT , receiver INT , amount DEC );


