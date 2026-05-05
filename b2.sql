create database b2;
use b2;

drop database b2;

CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    age INT,
    address VARCHAR(255)
);

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients (full_name, phone, age, address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', i),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;

END //

DELIMITER ;
CALL SeedPatients();

select * from Patients;

create index Patientss on Patients(phone);
explain analyze select * from Patients where phone = '0907'

-- truwoc khi tao index
--  '-> Filter: (patients.phone = \'0907\')  (cost=2057 rows=2033) (actual time=0.241..7.1 rows=1 loops=1)\n    -> Table scan on Patients  (cost=2057 rows=20332) (actual time=0.233..5.58 rows=20176 loops=1)\n'

-- sau khi tao index
--  '-> Index lookup on Patients using Patientss (phone=\'0907\')  (cost=0.35 rows=1) (actual time=0.0331..0.035 rows=1 loops=1)\n'


