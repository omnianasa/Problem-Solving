DECLARE
  v_dept   departments.department_id%TYPE;
  v_name   departments.department_name%TYPE;
  v_people PLS_INTEGER;
  v_total  NUMBER;
  v_avg    NUMBER;
BEGIN
  SELECT department_id INTO v_dept FROM dept_input;
  -- the name, then COUNT, SUM and AVG
  SELECT department_name INTO v_name FROM departments WHERE department_id = v_dept;
   SELECT COUNT(*), SUM(salary), AVG(salary)
   INTO   v_people, v_total, v_avg
   FROM   employees
   WHERE  department_id = v_dept;
   DBMS_OUTPUT.PUT_LINE(v_name || ': ' || v_people || ' people, total ' || NVL(v_total, 0) || ', average ' || NVL(TO_CHAR(ROUND(v_avg, 2)), 'n/a'));
END;
/