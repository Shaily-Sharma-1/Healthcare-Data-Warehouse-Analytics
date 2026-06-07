
DELIMITER $$

CREATE TRIGGER trg_admission_audit
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
 INSERT INTO audit_log(table_name,record_id,action_type)
 VALUES('admissions',NEW.admission_id,'INSERT');
END$$

DELIMITER ;
