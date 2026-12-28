DECLARE
  -- v_invoice_date, v_due_date, v_paid_date
  v_invoice_date DATE := DATE '2026-06-15';
  v_paid_date   DATE := DATE '2026-07-22';
  v_due_date  DATE ;
  
BEGIN
  v_due_date := v_invoice_date + 30;
  DBMS_OUTPUT.PUT_LINE('Invoice date: ' || v_invoice_date);
  DBMS_OUTPUT.PUT_LINE('Due date: ' || v_due_date);
  DBMS_OUTPUT.PUT_LINE('Days late: ' || (v_paid_date - v_due_date));
END;
/