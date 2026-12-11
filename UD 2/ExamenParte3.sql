-- 1.
CREATE USER IF NOT EXISTS 'laura'@'localhost' IDENTIFIED BY 'Laura_2026!';

-- 2.
CREATE USER IF NOT EXISTS 'marcos'@'localhost' IDENTIFIED BY 'Marcos_2026!';

-- 3.
CREATE ROLE IF NOT EXISTS rol_profesor;

-- 4.
GRANT SELECT, INSERT, UPDATE
ON examenUD2.*
TO rol_profesor;

-- 5.
GRANT rol_profesor TO 'laura'@'localhost';

-- 6.
SET DEFAULT ROLE rol_profesor FOR 'laura'@'localhost';

-- 7.
GRANT SELECT
ON examenUD2.*
TO 'marcos'@'localhost';

-- 8.
REVOKE UPDATE
ON examenUD2.*
FROM rol_profesor;

-- 9.
SHOW GRANTS FOR 'laura'@'localhost';
SHOW GRANTS FOR 'marcos'@'localhost';
SHOW GRANTS FOR rol_profesor;