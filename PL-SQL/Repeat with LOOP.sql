DECLARE
  v_laps NUMBER;
  v_i    PLS_INTEGER := 1;
BEGIN
  SELECT laps INTO v_laps FROM lap_input;
  -- LOOP … EXIT WHEN … END LOOP;
LOOP 
   EXIT WHEN v_i > v_laps;
  DBMS_OUTPUT.PUT_LINE('Lap ' || v_i);
  v_i := v_i + 1;
 
END LOOP;
  DBMS_OUTPUT.PUT_LINE('Finished');
END;
/