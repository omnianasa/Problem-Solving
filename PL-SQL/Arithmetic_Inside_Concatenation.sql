DECLARE
  v_subtotal NUMBER(8,2) := 29.97;
  v_shipping NUMBER(8,2) := 4.50;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Subtotal: ' || v_subtotal);
  DBMS_OUTPUT.PUT_LINE('Shipping: ' || v_shipping);
  DBMS_OUTPUT.PUT_LINE('Total: ' || (v_subtotal + v_shipping));
END;
/