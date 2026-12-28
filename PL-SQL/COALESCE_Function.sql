DECLARE
  v_last_name employees.last_name%TYPE;
  v_phone     employees.phone_number%TYPE;
  v_email     employees.email%TYPE;
BEGIN
  SELECT last_name,  phone_number, email INTO v_last_name, v_phone, v_email
  FROM employees
  WHERE employee_id = 112;
  DBMS_OUTPUT.PUT_LINE('Contact ' || v_last_name || ': ' || COALESCE(v_phone, v_email || '@harbor.example', 'no contact'));
END;
/