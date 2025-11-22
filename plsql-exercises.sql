-- ***************
-- PL/SQL Basic and Conditional Exercises (PLSQL -1 Exercise.pdf)
-- ***************

-- 1. محاسبه حقوق سالانه (Basic & Variables)
DECLARE
    v_basic_salary NUMBER := 5000;
    v_bonus        NUMBER := 500;
    v_annual_salary NUMBER;
BEGIN
    v_annual_salary := (v_basic_salary + v_bonus) * 12;
    DBMS_OUTPUT.PUT_LINE('Annual Salary: ' || v_annual_salary);
END;
/

-- 2. محاسبه میانگین نمرات (Basic & Variables)
DECLARE
    v_sub1_marks NUMBER := 85;
    v_sub2_marks NUMBER := 92;
    v_sub3_marks NUMBER := 78;
    v_average_marks NUMBER;
BEGIN
    v_average_marks := (v_sub1_marks + v_sub2_marks + v_sub3_marks) / 3;
    DBMS_OUTPUT.PUT_LINE('Average Marks: ' || ROUND(v_average_marks, 2));
END;
/

-- 3. بررسی موجودی حساب (IF-ELSIF)
DECLARE
    v_balance NUMBER := 4500;
    v_message VARCHAR2(50);
BEGIN
    IF v_balance < 1000 THEN
        v_message := 'Low Balance';
    ELSIF v_balance >= 1000 AND v_balance <= 5000 THEN
        v_message := 'Sufficient Balance';
    ELSE
        v_message := 'High Balance';
    END IF;
    DBMS_OUTPUT.PUT_LINE('Status: ' || v_message);
END;
/

-- 4. سیستم درجه‌بندی (CASE Statement)
DECLARE
    v_percentage NUMBER := 82;
    v_grade VARCHAR2(10);
BEGIN
    CASE
        WHEN v_percentage BETWEEN 90 AND 100 THEN
            v_grade := 'A Grade';
        WHEN v_percentage BETWEEN 75 AND 89 THEN
            v_grade := 'B Grade';
        WHEN v_percentage BETWEEN 50 AND 74 THEN
            v_grade := 'C Grade';
        ELSE
            v_grade := 'Fail';
    END CASE;
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
END;
/

-- 5. محاسبه صورتحساب نهایی با تخفیف
DECLARE
    v_original_bill NUMBER := 3500;
    v_discount_rate NUMBER := 0;
    v_final_bill NUMBER;
BEGIN
    IF v_original_bill > 5000 THEN
        v_discount_rate := 0.20;
    ELSIF v_original_bill >= 2000 AND v_original_bill <= 5000 THEN
        v_discount_rate := 0.10;
    ELSE
        v_discount_rate := 0;
    END IF;
    v_final_bill := v_original_bill - (v_original_bill * v_discount_rate);
    DBMS_OUTPUT.PUT_LINE('Final Bill: ' || v_final_bill);
END;
/

-- 6. جدول ضرب (FOR LOOP)
DECLARE
    v_number NUMBER := 7;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Multiplication Table of '  v_number  ':');
    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(v_number  ' x '  i  ' = '  (v_number * i));
    END LOOP;
END;
/

-- 7. چاپ شناسه‌های کارمندان (FOR LOOP)
BEGIN
    DBMS_OUTPUT.PUT_LINE('Employee IDs (100-120):');
    FOR emp_id IN 100..120 LOOP
        DBMS_OUTPUT.PUT_LINE('Employee ID: ' || emp_id);
    END LOOP;
END;
/

-- 8. محاسبه فاکتوریل (WHILE loop)
DECLARE
    v_num NUMBER := 5;
    v_factorial NUMBER := 1;
    v_counter NUMBER;
BEGIN
    v_counter := v_num;
    WHILE v_counter >= 1 LOOP
        v_factorial := v_factorial * v_counter;
        v_counter := v_counter - 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Factorial of '  v_num  ' is: ' || v_factorial);
END;
/

-- 9. شمارش معکوس (REVERSE FOR loop)
BEGIN
    DBMS_OUTPUT.PUT_LINE('Countdown:');
    FOR i IN REVERSE 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/

-- 10. چاپ نام کارکنان بخش IT (FOR loop با SELECT)
-- (Requires employees table with dept_id='IT')
BEGIN
    DBMS_OUTPUT.PUT_LINE('Employees in IT Department:');
    FOR emp_rec IN (SELECT emp_name FROM employees WHERE dept_id = 'IT')
    LOOP
        DBMS_OUTPUT.PUT_LINE('Name: ' || emp_rec.emp_name);
    END LOOP;
END;
/

-- 11. افزایش ۱۰٪ حقوق (بروزرسانی در حلقه)
-- (Requires employees table)
DECLARE
    CURSOR c_low_salary IS
        SELECT emp_id, salary
        FROM employees
        WHERE salary < 3000
        FOR UPDATE OF salary;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Updating salaries...');
    FOR emp_rec IN c_low_salary LOOP
        UPDATE employees
        SET salary = emp_rec.salary * 1.10
        WHERE CURRENT OF c_low_salary;
    END LOOP;
    -- COMMIT; 
    DBMS_OUTPUT.PUT_LINE('Salary update completed for low-salary employees.');
END;
/
