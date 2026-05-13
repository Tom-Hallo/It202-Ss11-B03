DELIMITER //
DROP PROCEDURE IF EXISTS TinhChiPhiXuatVien //
CREATE PROCEDURE TinhChiPhiXuatVien(
    IN p_tong_chi_phi DECIMAL(15,2),
    IN p_dien_benh_nhan VARCHAR(20),
    OUT p_so_tien_phai_thu DECIMAL(15,2),
    OUT p_thong_bao VARCHAR(100)
)
BEGIN
    IF p_tong_chi_phi < 0 THEN
        SET p_so_tien_phai_thu = 0;
        SET p_thong_bao = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_dien_benh_nhan
            WHEN 'BHYT' THEN 
                SET p_so_tien_phai_thu = p_tong_chi_phi * 0.2;
            WHEN 'VIP' THEN 
                SET p_so_tien_phai_thu = p_tong_chi_phi * 0.9;
            WHEN 'THUONG' THEN 
                SET p_so_tien_phai_thu = p_tong_chi_phi;
            ELSE 
                SET p_so_tien_phai_thu = p_tong_chi_phi; -- Mặc định nếu nhập sai diện
        END CASE;
        SET p_thong_bao = 'Đã tính toán xong';
    END IF;
END //
DELIMITER ;

SET @tien_thu = 0;
SET @msg = '';

-- TH 1: BHYT 
CALL TinhChiPhiXuatVien(1000000, 'BHYT', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;

-- TH 2: VIP 
CALL TinhChiPhiXuatVien(1000000, 'VIP', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;

-- TH 3: THUONG 
CALL TinhChiPhiXuatVien(1000000, 'THUONG', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;

-- TH 4: Chặn dữ liệu âm
CALL TinhChiPhiXuatVien(-500000, 'BHYT', @tien_thu, @msg);
SELECT @tien_thu AS SoTien, @msg AS ThongBao;