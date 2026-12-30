DECLARE
  v_cutoff DATE;
BEGIN
  SELECT cutoff INTO v_cutoff FROM cutoff_input;
  -- DELETE, then report
  DELETE FROM job_history
  WHERE  end_date < v_cutoff;
   DBMS_OUTPUT.PUT_LINE('Deleted '||SQL%ROWCOUNT || ' job history rows ended before ' || v_cutoff);
END;
/