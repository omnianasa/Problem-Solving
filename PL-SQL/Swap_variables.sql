DECLARE
  v_first  VARCHAR2(20) := 'Ada';
  v_second VARCHAR2(20) := 'Grace';
  -- declare a temporary variable
  v_tmp VARCHAR(20);
BEGIN
  DBMS_OUTPUT.PUT_LINE('Before: ' || v_first || ', ' || v_second);
  v_tmp := v_first;
  v_first := v_second;
  v_second := v_tmp;

  DBMS_OUTPUT.PUT_LINE('After: ' || v_first || ', ' || v_second);
END;
/