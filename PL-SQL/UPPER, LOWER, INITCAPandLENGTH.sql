DECLARE
  v_first   employees.first_name%TYPE;
  v_last    employees.last_name%TYPE;
  v_display VARCHAR2(60);
BEGIN
  SELECT first_name, last_name INTO v_first, v_last FROM employees WHERE employee_id = 141;
  -- build v_display, then print it with its length
  DBMS_OUTPUT.PUT_LINE(UPPER(v_last) || ', ' || INITCAP(v_first) || ' (' || (LENGTH(v_first) + LENGTH(v_last) + 2) || ' characters)');
END;
/