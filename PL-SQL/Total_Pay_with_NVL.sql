DECLARE
  v_salary     employees.salary%TYPE;
  v_commission employees.commission_pct%TYPE;
  v_total      NUMBER;
BEGIN
  SELECT salary, commission_pct
  INTO   v_salary, v_commission
  FROM   employees
  WHERE  employee_id = 125;

  v_total := v_salary * (1 + NVL(v_commission, 0));
  DBMS_OUTPUT.PUT_LINE('Total pay: ' || v_total);
END;
/