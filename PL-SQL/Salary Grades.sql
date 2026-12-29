DECLARE
  v_last   employees.last_name%TYPE;
  v_salary employees.salary%TYPE;
  v_grade  CHAR(1);
BEGIN
  SELECT last_name, salary INTO v_last, v_salary FROM employees WHERE employee_id = 143;
  -- CASE WHEN … END CASE;
  CASE
  WHEN v_salary >= 25000 THEN v_grade := 'F';
  WHEN v_salary >= 15000 THEN v_grade := 'E';
  WHEN v_salary >= 10000 THEN v_grade := 'D';
  WHEN v_salary >= 6000 THEN v_grade := 'C';
  WHEN v_salary >= 3000 THEN v_grade := 'B';
  ELSE                        v_grade := 'A';
END CASE;
  DBMS_OUTPUT.PUT_LINE(v_last || ': ' || v_salary || ' is grade ' || v_grade);
END;
/