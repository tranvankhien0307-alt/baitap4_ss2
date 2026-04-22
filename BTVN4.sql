-- giải pháp 1: alter trực tiếp cột
alter table users
modify phone varchar(15);

-- giải pháp 2: thêm cột mới + migrate dần
alter table users
add phone_new varchar(15);

-- Đánh giá
-- giải pháp 1: đơn giản, nhưng rủi ro cao, khả năng rollback khó
-- giải pháp 2: phức tạp hơn, rủi ro thấp, khả năng rollback cao
-- => chọn giải pháp 2

