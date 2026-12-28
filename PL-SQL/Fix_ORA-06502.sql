DECLARE
  v_first     VARCHAR2(20) := 'Samuel';
  v_last      VARCHAR2(25) := 'Adeyemi';
  v_full_name VARCHAR2(45);
BEGIN
  v_full_name := v_first || ' ' || v_last;
  DBMS_OUTPUT.PUT_LINE('Full name: ' || v_full_name || ' (' || LENGTH(v_full_name) || ' characters)');
END;
/