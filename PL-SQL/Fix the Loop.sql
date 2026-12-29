DECLARE
  v_i   PLS_INTEGER := 1;
  v_sum PLS_INTEGER := 0;
BEGIN
  LOOP
    EXIT WHEN v_i > 10;
    v_sum := v_sum + v_i;
    v_i := v_i + 1;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Sum of 1..10: ' || v_sum);
END;
/