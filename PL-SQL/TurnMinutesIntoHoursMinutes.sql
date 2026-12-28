DECLARE
  v_minutes timesheet.minutes_spent%TYPE;
BEGIN
  SELECT minutes_spent INTO v_minutes FROM timesheet WHERE task_id = 1;
  -- print hours and minutes
 DBMS_OUTPUT.PUT_LINE('Task 1: ' || TRUNC(v_minutes / 60) || ' h ' || MOD(v_minutes, 60) || ' min');
END;
/