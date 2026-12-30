DECLARE
  v_id   employees.employee_id%TYPE;
  v_last employees.last_name%TYPE;
BEGIN
  SELECT employee_id INTO v_id FROM lookup_input;
  SELECT last_name INTO v_last FROM employees WHERE employee_id = v_id;
  DBMS_OUTPUT.PUT_LINE('Employee ' || v_id || ' is ' || v_last);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('No employee with id ' || v_id);
END;
/