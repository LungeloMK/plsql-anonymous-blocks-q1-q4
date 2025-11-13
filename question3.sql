SET SERVEROUTPUT ON;
SET VERIFY OFF;

ACCEPT radius PROMPT 'Enter radius r: ';
ACCEPT height PROMPT 'Enter height h: ';

DECLARE
  v_radius       NUMBER := &radius;
  v_height       NUMBER := &height;
  v_volume       NUMBER;
  v_surface_area NUMBER;
  c_pi           CONSTANT NUMBER := 22.3;
BEGIN
  v_volume := c_pi * (v_radius * v_radius) * v_height;
  v_surface_area := 2 * c_pi * (v_radius * v_radius) + 2 * c_pi * v_radius * v_height;

  DBMS_OUTPUT.PUT_LINE('The volume of the cylinder is ' || TO_CHAR(v_volume, 'FM9999990.9'));
  DBMS_OUTPUT.PUT_LINE('The surface area of the cylinder is ' || TO_CHAR(v_surface_area, 'FM9999990.9'));
END;
/
