DECLARE
  v_last       employees.last_name%TYPE;
  v_commission employees.commission_pct%TYPE;
  v_bonus_type VARCHAR2(10);
BEGIN
  SELECT last_name, commission_pct INTO v_last, v_commission FROM employees WHERE employee_id = 125;
  IF v_commission IS NULL OR v_commission < 0.15 THEN
    v_bonus_type := 'standard';
  ELSE
    v_bonus_type := 'premium';
  END IF;
  DBMS_OUTPUT.PUT_LINE(v_last || ': ' || v_bonus_type || ' bonus');
END;
/