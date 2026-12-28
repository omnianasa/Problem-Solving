DECLARE
  c_vat_rate CONSTANT NUMBER := 0.20;
  c_book_rate CONSTANT NUMBER :=0.05;
  v_net      NUMBER := 250;
BEGIN
  DBMS_OUTPUT.PUT_LINE('VAT: ' || v_net * c_vat_rate);
  DBMS_OUTPUT.PUT_LINE('VAT on books: ' || v_net * c_book_rate);
END;
/