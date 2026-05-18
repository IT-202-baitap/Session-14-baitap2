DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //

CREATE PROCEDURE TranferBed(IN p_patient INT, IN p_new_bed_id INT)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
	END;
    
    START TRANSACTION;
    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;
    
    COMMIT;                                              
END//

DELIMITER ;