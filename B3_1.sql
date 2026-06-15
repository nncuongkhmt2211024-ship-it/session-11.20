CREATE TABLE accounts (
  account_id SERIAL PRIMARY KEY,
  owner_name VARCHAR(100),
  balance NUMERIC(10,2)
);

INSERT INTO accounts (owner_name, balance)
VALUES ('A', 500.00), ('B', 300.00);



-- a. Bắt đầu transaction
BEGIN;

-- b. Cập nhật giảm số dư của A
UPDATE accounts
SET balance = balance - 100.00
WHERE owner_name = 'A';

-- b. Cập nhật tăng số dư của B
UPDATE accounts
SET balance = balance + 100.00
WHERE owner_name = 'B';

-- c. Hoàn tất giao dịch và lưu vào database
COMMIT;

-- d. Kiểm tra số dư mới của cả hai tài khoản
SELECT * FROM accounts;




BEGIN;


UPDATE accounts
SET balance = balance - 100.00
WHERE owner_name = 'A';


UPDATE accounts
SET balance = balance + 100.00
WHERE account_id = 999;


ROLLBACK;


SELECT * FROM accounts;