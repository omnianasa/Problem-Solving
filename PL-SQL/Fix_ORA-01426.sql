DECLARE
  c_ms_per_second    CONSTANT NUMBER := 1000;
  v_seconds_per_year PLS_INTEGER := 365 * 24 * 60 * 60;
  v_ms_per_year      NUMBER;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Seconds per year: ' || v_seconds_per_year);
  v_ms_per_year := v_seconds_per_year * c_ms_per_second;
  DBMS_OUTPUT.PUT_LINE('Milliseconds per year: ' || v_ms_per_year);
END;
/