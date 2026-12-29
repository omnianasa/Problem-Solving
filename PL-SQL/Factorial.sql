DECLARE
  v_n      NUMBER;
  v_result NUMBER;
BEGIN
  SELECT n INTO v_n FROM factorial_input;
  -- multiply 1 × 2 × … × n
  v_result := 1;
  FOR i IN 1 .. v_n LOOP 
    v_result := v_result * i;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE(v_n || '! = ' || v_result);
END;
/