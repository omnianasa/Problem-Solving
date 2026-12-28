<<payroll>>
DECLARE
  v_rate NUMBER := 0.05;     -- company-wide raise
BEGIN
  DECLARE
    v_rate NUMBER := 0.08;   -- raise for the IT department
  BEGIN
    DBMS_OUTPUT.PUT_LINE('Company rate: ' || payroll.v_rate);
    DBMS_OUTPUT.PUT_LINE('IT rate: ' || v_rate);
  END;
END payroll;
/