SET SERVEROUTPUT ON;
SET VERIFY OFF;

ACCEPT radius PROMPT 'Enter radius r: ';
ACCEPT choice PROMPT 'Enter choice (1=diameter, 2=circumference, 3=area, 4=exit): ';

DECLARE
  v_radius        NUMBER := &radius;
  v_choice        NUMBER := &choice;
  v_diameter      NUMBER;
  v_circumference NUMBER;
  v_area          NUMBER;
  c_pi            CONSTANT NUMBER := 22/7; -- π approximation
BEGIN
  IF v_choice = 1 THEN
    v_diameter := 2 * v_radius;
    DBMS_OUTPUT.PUT_LINE('Diameter = ' || TO_CHAR(v_diameter, 'FM9999990.0'));
  ELSIF v_choice = 2 THEN
    v_circumference := 2 * c_pi * v_radius;
    DBMS_OUTPUT.PUT_LINE('Circumference = ' || TO_CHAR(v_circumference, 'FM9999990.0'));
  ELSIF v_choice = 3 THEN
    v_area := c_pi * v_radius * v_radius;
    DBMS_OUTPUT.PUT_LINE('Area of a circle = ' || TO_CHAR(v_area, 'FM9999990.0'));
  ELSIF v_choice = 4 THEN
    DBMS_OUTPUT.PUT_LINE('Program exited.');
  ELSE
    DBMS_OUTPUT.PUT_LINE('Invalid choice. Please enter 1, 2, 3, or 4.');
  END IF;

  DBMS_OUTPUT.PUT_LINE('Note:');
  DBMS_OUTPUT.PUT_LINE('Diameter = 2r');
  DBMS_OUTPUT.PUT_LINE('Circumference = 2πr');
  DBMS_OUTPUT.PUT_LINE('Area of a circle = πr^2');
END;
/
