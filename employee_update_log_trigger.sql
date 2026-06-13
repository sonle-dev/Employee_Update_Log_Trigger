CREATE DATABASE employee_management_db;

\c employee_management_db;

CREATE SCHEMA company;

SET search_path TO company;

-- Xóa bảng nếu chạy lại
DROP TABLE IF EXISTS employee_log;
DROP TABLE IF EXISTS employees;

-- TẠO BẢNG EMPLOYEES


CREATE TABLE employees (
                           emp_id SERIAL PRIMARY KEY,
                           name VARCHAR(50) NOT NULL,
                           position VARCHAR(50) NOT NULL
);


--  TẠO BẢNG EMPLOYEE_LOG


CREATE TABLE employee_log (
                              log_id SERIAL PRIMARY KEY,
                              emp_name VARCHAR(50),
                              action_time TIMESTAMP
);

-- THÊM DỮ LIỆU MẪU

INSERT INTO employees(name, position)
VALUES
    ('Nguyen Van A', 'Developer'),
    ('Tran Thi B', 'Tester'),
    ('Le Van C', 'Designer');

SELECT emp_id,
       name,
       position
FROM employees
ORDER BY emp_id;

-- FUNCTION GHI LOG UPDATE

CREATE OR REPLACE FUNCTION log_employee_update()
RETURNS TRIGGER
LANGUAGE plpgsql
AS
$$
BEGIN

INSERT INTO employee_log(
    emp_name,
    action_time
)
VALUES (
           NEW.name,
           NOW()
       );

RETURN NEW;

END;
$$;

-- TẠO TRIGGER


CREATE TRIGGER trg_employee_update
    AFTER UPDATE
    ON employees
    FOR EACH ROW
    EXECUTE FUNCTION log_employee_update();

-- THỰC HIỆN UPDATE


UPDATE employees
SET position = 'Senior Developer'
WHERE emp_id = 1;

UPDATE employees
SET position = 'QA Engineer'
WHERE emp_id = 2;

UPDATE employees
SET name = 'Le Van D',
    position = 'UI/UX Designer'
WHERE emp_id = 3;

-- KIỂM TRA KẾT QUẢ

SELECT emp_id,
       name,
       position
FROM employees
ORDER BY emp_id;

SELECT log_id,
       emp_name,
       action_time
FROM employee_log
ORDER BY log_id;