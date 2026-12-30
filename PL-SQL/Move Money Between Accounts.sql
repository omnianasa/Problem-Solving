DECLARE
  r transfer_request%ROWTYPE;
BEGIN
  SELECT * INTO r FROM transfer_request;
 
  UPDATE accounts SET balance = balance - r.amount WHERE account_id = r.from_account;
  UPDATE accounts SET balance = balance + r.amount WHERE account_id = r.to_account;
 
  INSERT INTO transactions (txn_id, account_id, txn_type, amount, txn_date, description)
  VALUES (txn_seq.NEXTVAL, r.from_account, 'TRANSFER_OUT', r.amount, DATE '2026-06-30', 'Transfer to ' || r.to_account);
  INSERT INTO transactions (txn_id, account_id, txn_type, amount, txn_date, description)
  VALUES (txn_seq.NEXTVAL, r.to_account, 'TRANSFER_IN', r.amount, DATE '2026-06-30', 'Transfer from ' || r.from_account);
 
  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Transferred ' || r.amount || ' from ' || r.from_account || ' to ' || r.to_account);
END;
/