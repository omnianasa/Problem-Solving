DECLARE
  v_product VARCHAR2(30) := 'Coffee Mug';
  v_qty     NUMBER       := 3;
  v_price   NUMBER(6,2)  := 9.99;
BEGIN
  -- print: 3 x Coffee Mug at 9.99 each
  DBMS_OUTPUT.PUT_LINE(v_qty || ' x ' || v_product || ' at '|| v_price || ' each');
END;
/