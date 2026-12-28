DECLARE
  v_last   employees.last_name%TYPE;
  v_salary employees.salary%TYPE;
BEGIN
  SELECT last_name, salary INTO v_last, v_salary FROM employees WHERE employee_id = 100;
  -- print the padded line
  DBMS_OUTPUT.PUT_LINE(RPAD(v_last, 15, '.') || LPAD(v_salary, 8));
END;
/