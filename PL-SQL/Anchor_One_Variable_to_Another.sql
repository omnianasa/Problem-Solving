DECLARE
  -- v_salary, v_bonus, v_total
  v_salary employees.salary%TYPE;
  v_bonus employees.salary%TYPE;
  v_total employees.salary%TYPE;
BEGIN
  SELECT salary INTO v_salary
  FROM employees
  WHERE EMPLOYEE_ID = 132;

  v_bonus := v_salary * (0.125);
  v_total := v_bonus + v_salary;
  DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
  DBMS_OUTPUT.PUT_LINE('Bonus: ' || v_bonus);
  DBMS_OUTPUT.PUT_LINE('Total: ' || v_total);
END;
/