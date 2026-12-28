DECLARE
  c_pool      CONSTANT NUMBER := 12000;
  v_headcount PLS_INTEGER;
  v_share     NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_headcount FROM employees WHERE department_id = 70;
  v_share := c_pool / NULLIF(v_headcount, 0);
  DBMS_OUTPUT.PUT_LINE('Research bonus per person: ' || NVL(TO_CHAR(v_share), 'n/a'));
END;
/