
DELIMITER $$

CREATE PROCEDURE generate_patients(IN n INT)
BEGIN
 DECLARE i INT DEFAULT 1;
 WHILE i <= n DO
   INSERT INTO patients(first_name,last_name,gender,dob,blood_group)
   VALUES(
    CONCAT('Patient',i),
    CONCAT('LN',i),
    IF(RAND()>0.5,'Male','Female'),
    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*30000) DAY),
    ELT(FLOOR(1+RAND()*8),'A+','A-','B+','B-','AB+','AB-','O+','O-')
   );
   SET i=i+1;
 END WHILE;
END$$

DELIMITER ;
