DECLARE
  v_attempts PLS_INTEGER NOT NULL := 0;
BEGIN
  v_attempts := v_attempts + 1;
  v_attempts := v_attempts + 1;
  DBMS_OUTPUT.PUT_LINE('Attempts: ' || v_attempts);
END;
/