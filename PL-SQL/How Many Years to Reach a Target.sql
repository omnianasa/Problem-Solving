DECLARE
  v_balance NUMBER(12,2);
  v_target  NUMBER(12,2);
  v_rate    NUMBER(5,2);
  v_years   PLS_INTEGER := 0;
BEGIN
  SELECT start_balance, target, rate_pct INTO v_balance, v_target, v_rate FROM savings_input;
  -- WHILE … LOOP … END LOOP;
  WHILE v_balance < v_target LOOP
    v_balance := ROUND(v_balance * (1 + v_rate / 100), 2);
    v_years   := v_years + 1;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Reached ' || v_target || ' after ' || v_years || ' years: ' || v_balance);
END;
/