DECLARE
  v_last_name  employees.last_name%TYPE;
  v_commission employees.commission_pct%TYPE;
BEGIN
  SELECT last_name, commission_pct INTO v_last_name, v_commission
  FROM employees
  WHERE employee_id = 125;
  DBMS_OUTPUT.PUT_LINE(v_last_name || ': ' || NVL2(v_commission, 'on commission', 'salary only'));
  
END;
/