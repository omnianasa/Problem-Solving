DECLARE
  v_n   NUMBER;
  v_sum NUMBER := 0;
BEGIN
  SELECT n INTO v_n FROM skip_input;
  -- FOR loop with CONTINUE WHEN
  FOR i IN 1 .. v_n LOOP
  CONTINUE WHEN MOD(i, 3) = 0;      -- skip even numbers
  v_sum := v_sum + i;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Sum of 1..' || v_n || ' without multiples of 3: ' || v_sum);
END;
/