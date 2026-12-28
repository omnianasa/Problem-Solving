DECLARE
  v_count PLS_INTEGER;
BEGIN
  SELECT COUNT(*)
  INTO   v_count
  FROM   employees
  WHERE  commission_pct IS NULL;

  DBMS_OUTPUT.PUT_LINE('Employees without commission: ' || v_count);
END;
/