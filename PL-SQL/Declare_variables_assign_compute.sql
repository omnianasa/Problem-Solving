DECLARE
  v_rate NUMBER(6,2) := 42.50;
  v_hours NUMBER(4,1)  DEFAULT 37.5;
  v_pay NUMBER(8,2);
  
BEGIN
  -- Weekly pay: ...
  v_pay := v_rate * v_hours;
  DBMS_OUTPUT.PUT_LINE('Weekly pay: ' || v_pay);
  -- New rate: ...
  v_rate := 1.1 * v_rate ;
  DBMS_OUTPUT.PUT_LINE('New rate: ' || v_rate);
  -- New weekly pay: ...
  v_pay := v_rate * v_hours;
  DBMS_OUTPUT.PUT_LINE('New weekly pay: ' || v_pay);
  NULL;
END;
/