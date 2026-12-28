DECLARE
  v_first employees.first_name%TYPE;
  v_last  employees.last_name%TYPE;
  v_login VARCHAR2(8);
BEGIN
  SELECT first_name, last_name INTO v_first, v_last FROM employees WHERE employee_id = 121;
  -- build v_login
  v_login := SUBSTR(LOWER(SUBSTR(v_first, 1, 1) || v_last), 1, 8);
  DBMS_OUTPUT.PUT_LINE('Login for ' || v_first || ' ' || v_last || ': ' || v_login);
END;
/