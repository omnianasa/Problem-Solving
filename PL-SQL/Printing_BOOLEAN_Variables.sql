DECLARE
  v_age        NUMBER  := 17;
  v_has_ticket BOOLEAN := TRUE;
  -- declare v_is_adult and v_can_enter
  v_is_adult BOOLEAN := v_age >= 18;
  v_can_enter BOOLEAN; 
BEGIN
  -- set them from conditions, then print both as YES or NO
  v_can_enter := v_is_adult AND v_has_ticket;
  DBMS_OUTPUT.PUT_LINE('Adult: ' || CASE WHEN v_is_adult THEN 'YES' ELSE 'NO' END);
  DBMS_OUTPUT.PUT_LINE('Can enter: ' || CASE WHEN v_can_enter THEN 'YES' ELSE 'NO' END);
END;
/