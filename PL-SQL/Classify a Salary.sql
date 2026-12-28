DECLARE
  v_last   employees.last_name%TYPE;
  v_salary employees.salary%TYPE;
  v_band   VARCHAR2(10);
BEGIN
  SELECT last_name, salary INTO v_last, v_salary FROM employees WHERE employee_id = 132;
  -- IF … ELSIF … ELSE … END IF;
  IF v_salary >=10000 THEN
    v_band := 'High';
  ELSIF v_salary >=6000  THEN
    v_band := 'Medium';
  ELSE
    v_band := 'Low';
  END IF;
  DBMS_OUTPUT.PUT_LINE(v_last || ': ' || v_band);
END;
/