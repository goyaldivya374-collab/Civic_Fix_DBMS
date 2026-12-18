
USE civicfix_phase3;

DELIMITER $$

CREATE TRIGGER trg_validate_complaint_official
BEFORE INSERT ON Complaint_Update
FOR EACH ROW
BEGIN
    DECLARE v_role VARCHAR(20);

    SELECT Role INTO v_role
    FROM `User`
    WHERE User_ID = NEW.Official_ID;

    IF v_role IS NULL OR v_role <> 'Official' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only a registered Official can update complaint status';
    END IF;
END$$

DELIMITER ;

SHOW TRIGGERS FROM civicfix_phase3;
