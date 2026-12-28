DECLARE
  v_total NUMBER := 120;
  v_count NUMBER := 0;
  v_avg   NUMBER;
BEGIN
  v_avg := v_total / v_count;
  DBMS_OUTPUT.PUT_LINE('Average: ' || v_avg);
EXCEPTION
  WHEN ZERO_DIVIDE THEN
  DBMS_OUTPUT.PUT_LINE('No items to average');
END;
/