-- 1. Thêm cột mới
ALTER TABLE users
ADD COLUMN phone_new VARCHAR(15);

-- 2. Migrate dữ liệu (convert INT → VARCHAR)
UPDATE users
SET phone_new = CAST(phone AS CHAR);

-- 3. (OPTIONAL) xử lý số 0 bị mất nếu có logic phục hồi
-- ví dụ: thêm '0' vào đầu nếu cần
-- UPDATE users
-- SET phone_new = CONCAT('0', phone_new)
-- WHERE phone_new NOT LIKE '0%';

-- 4. Xóa cột cũ
ALTER TABLE users
DROP COLUMN phone;

-- 5. Đổi tên cột mới
ALTER TABLE users
CHANGE phone_new phone VARCHAR(15);
-- Đánh giá
-- giải pháp 1: đơn giản, nhưng rủi ro cao, khả năng rollback khó
-- giải pháp 2: phức tạp hơn, rủi ro thấp, khả năng rollback cao
-- => chọn giải pháp 2

