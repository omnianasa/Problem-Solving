DECLARE
  -- v_start, v_length, v_end
  v_start  TIMESTAMP := TIMESTAMP '2026-06-15 09:30:00';
  v_length INTERVAL DAY TO SECOND := INTERVAL '90' MINUTE;
  v_end TIMESTAMP;
BEGIN
  v_end := v_start + INTERVAL '90' MINUTE;
  DBMS_OUTPUT.PUT_LINE('Starts: ' || v_start);
  DBMS_OUTPUT.PUT_LINE('Ends: ' || v_end);
END;
/