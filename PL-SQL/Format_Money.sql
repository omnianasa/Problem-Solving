DECLARE
  v_last   employees.last_name%TYPE;
  v_salary employees.salary%TYPE;
BEGIN
  SELECT last_name, salary INTO v_last, v_salary FROM employees WHERE employee_id = 100;
  -- format the monthly and yearly salary
   DBMS_OUTPUT.PUT_LINE(v_last || ': ' || TO_CHAR(v_salary, 'FM$99,990.00')||' a month, '|| TO_CHAR(v_salary*12, 'FM$999,999,990.00')|| ' a year');
END;
/