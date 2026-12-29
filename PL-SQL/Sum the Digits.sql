DECLARE
  v_original NUMBER;
  v_n        NUMBER;
  v_sum      NUMBER := 0;
BEGIN
  SELECT n INTO v_original FROM digits_input;
  v_n := v_original;
  -- loop over the digits
LOOP
  EXIT WHEN v_n = 0;
  v_sum := v_sum + MOD(v_n, 10);
  v_n   := TRUNC(v_n / 10);
END LOOP;
  DBMS_OUTPUT.PUT_LINE('Digit sum of ' || v_original || ': ' || v_sum);
END;
/