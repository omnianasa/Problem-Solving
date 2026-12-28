DECLARE
  v_hired employees.hire_date%TYPE;
BEGIN
  SELECT hire_date INTO v_hired FROM employees WHERE employee_id = 130;
  -- three TO_CHAR calls
  DBMS_OUTPUT.PUT_LINE(TO_CHAR(v_hired, 'DD/MM/YYYY'));
  DBMS_OUTPUT.PUT_LINE(TO_CHAR(v_hired, 'FMDay, DD Month YYYY'));
  DBMS_OUTPUT.PUT_LINE(TO_CHAR(v_hired, 'YYYY-MM-DD'));
END;
/