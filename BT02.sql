-- Câu lệnh UPDATE để tái hiện lỗi
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- Giải thích: Phải dùng OLD.status. Vì OLD đại diện cho trạng thái trước khi UPDATE xảy ra. Ta cần kiểm tra xem bản ghi đã hoàn thành từ trước hay chưa, chứ không phải kiểm tra giá trị mới đang được cập nhật tới.

-- Sửa
DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Khong duoc thay doi lich kham da Completed';
    END IF;
END //

DELIMITER ;