SET SERVEROUTPUT ON;
SET VERIFY OFF;

ACCEPT isbn PROMPT 'Enter value for isbn: ';

DECLARE
  v_isbn     BK_BOOKS.ISBN%TYPE := '&isbn';
  v_title    BK_BOOKS.TITLE%TYPE;
  v_category BK_BOOKS.CATEGORY%TYPE;
  v_pubname  BK_PUBLISHER.NAME%TYPE;
  v_pubdate  BK_BOOKS.PUBDATE%TYPE;
  v_cost     BK_COSTS.COST%TYPE;
  v_retail   BK_COSTS.RETAIL%TYPE;
  v_profit   BK_COSTS.RETAIL%TYPE;
BEGIN
  SELECT b.TITLE,
         b.CATEGORY,
         p.NAME,
         b.PUBDATE,
         c.COST,
         c.RETAIL
    INTO v_title,
         v_category,
         v_pubname,
         v_pubdate,
         v_cost,
         v_retail
    FROM BK_BOOKS b
    JOIN BK_PUBLISHER p ON p.PUBID = b.PUBID
    JOIN BK_COSTS c     ON c.ISBN  = b.ISBN
   WHERE b.ISBN = v_isbn;

  v_profit := v_retail - v_cost;

  DBMS_OUTPUT.PUT_LINE('Book Details');
  DBMS_OUTPUT.PUT_LINE('================================');
  DBMS_OUTPUT.PUT_LINE('Title : ' || v_title);
  DBMS_OUTPUT.PUT_LINE('Category : ' || v_category);
  DBMS_OUTPUT.PUT_LINE('Published by : ' || v_pubname || ' (' || EXTRACT(YEAR FROM v_pubdate) || ')');
  DBMS_OUTPUT.PUT_LINE('Cost Price : R' || TO_CHAR(v_cost,   'FM999990.99'));
  DBMS_OUTPUT.PUT_LINE('Retail Price : R' || TO_CHAR(v_retail, 'FM999990.99'));
  DBMS_OUTPUT.PUT_LINE('Profit/Gain : R' || TO_CHAR(v_profit, 'FM999990.99'));
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('No details found for ISBN ' || v_isbn);
END;
/
