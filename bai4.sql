-- Giải pháp 1: IF...ELSE rẽ nhánh rõ ràng
-- Giải pháp 2: Query linh hoạt bằng WHERE điều kiện OR
-- Chọn Giải pháp 1 (IF...ELSE)

DELIMITER $$

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id VARCHAR(50),
    IN p_phone VARCHAR(20),
    OUT o_total_debt DECIMAL(15,2),
    OUT o_status_msg VARCHAR(255)
)
BEGIN
    DECLARE v_count INT DEFAULT 0;

    
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET o_total_debt = 0;
        SET o_status_msg = 'Lỗi: Vui lòng nhập ID hoặc Số điện thoại';
    
    ELSE

        
        IF p_patient_id IS NOT NULL THEN
            
            SELECT COUNT(*), IFNULL(SUM(debt_amount),0)
            INTO v_count, o_total_debt
            FROM patients
            WHERE patient_id = p_patient_id;

       
        ELSE
            
            SELECT COUNT(*), IFNULL(SUM(debt_amount),0)
            INTO v_count, o_total_debt
            FROM patients
            WHERE phone = p_phone;

        END IF;

      
        IF v_count = 0 THEN
            SET o_total_debt = 0;
            SET o_status_msg = 'Không tìm thấy bệnh nhân';
        ELSE
            SET o_status_msg = 'Tra cứu thành công';
        END IF;

    END IF;

END$$

DELIMITER ;

CALL GetPatientDebt('P001', NULL, @debt, @msg);
SELECT @debt, @msg;

CALL GetPatientDebt(NULL, '0901234567', @debt, @msg);
SELECT @debt, @msg;