CREATE DATABASE IF NOT EXISTS admin_tools;
USE admin_tools;

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    total_amount DECIMAL(15, 2),
    status VARCHAR(20),
    note TEXT
);

INSERT INTO Orders (user_id, total_amount, status, note) VALUES
(1, 3000000, 'DELIVERED', 'Giao gấp trong sáng nay'),
(NULL, 4500000, 'PENDING', 'Đơn hàng tự sinh'),
(2, 2500000, 'CANCELLED', 'Cần gấp'),
(3, 6000000, 'SHIPPING', 'Giao gấp'),
(4, 1500000, 'PENDING', 'Gấp'),
(NULL, 2200000, 'SUCCESS', 'Bình thường'),
(5, 3500000, 'SUCCESS', 'Không có từ khóa');

SELECT 
    *,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE 
    (total_amount BETWEEN 2000000 AND 5000000)
    AND (status <> 'CANCELLED')
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC;