DECLARE
  v_dept_name departments.department_name%TYPE;
BEGIN
  SELECT department_name
  INTO   v_dept_name
  FROM   departments
  WHERE  department_id = 50;

  DBMS_OUTPUT.PUT_LINE('Department 50: ' || v_dept_name);
END;
/