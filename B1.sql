-- lệnh CALL
CALL CancelAppointment();
-- xảy ra lỗi vì quy tắc hệ thống là chỉ hủy lịch khi status là pending nhưng trong 
-- Procedure thì thay đổi status qua id mà ko có kiểm tra status

-- xóa
DROP PROCEDURE IF EXISTS CancelAppointment;

-- sửa 

DELIMITER //
CREATE PROCEDURE CancelAppointment(IN ID_input INT )
BEGIN
	DECLARE temp_status VARCHAR(20);
    SELECT statuss INTO temp_status
    FROM Appointments
    WHERE   Apppointments_id = ID_input;
    
    IF temp_status = 'pending' THEN
		UPDATE Appointments
        SET statuss = 'Cancelled'
        WHERE ID_input = Appointments_id;
	END IF;
END //
DELIMITER ;

