SET SERVEROUTPUT ON;
SET VERIFY OFF;

ACCEPT isbn PROMPT 'Enter value for isbn: ';

DECLARE
  v_isbn       BK_BOOKS.ISBN%TYPE := '&isbn';
  v_title      BK_BOOKS.TITLE%TYPE;
  v_lname      BK_AUTHOR.LNAME%TYPE;
  v_fname      BK_AUTHOR.FNAME%TYPE;
  v_pubname    BK_PUBLISHER.NAME%TYPE;
  v_pubdate    BK_BOOKS.PUBDATE%TYPE;
  v_price      BK_BOOKS.PRICE%TYPE;
  v_total_cost NUMBER;
  c_vat        CONSTANT NUMBER := 0.14; -- 14% VAT
BEGIN
  SELECT b.TITLE,
         a.LNAME,
         a.FNAME,
         p.NAME,
         b.PUBDATE,
         b.PRICE
    INTO v_title,
         v_lname,
         v_fname,
         v_pubname,
         v_pubdate,
         v_price
    FROM BK_BOOKS b
    JOIN BK_AUTHOR a ON a.AUTHORID = b.AUTHORID
    JOIN BK_PUBLISHER p ON p.PUBID   = b.PUBID
   WHERE b.ISBN = v_isbn;

  v_total_cost := v_price * (1 + c_vat);

  DBMS_OUTPUT.PUT_LINE(v_title);
  DBMS_OUTPUT.PUT_LINE('By: ' || v_lname || ' (' || v_fname || ')');
  DBMS_OUTPUT.PUT_LINE('Published by: ' || v_pubname);
  DBMS_OUTPUT.PUT_LINE('Edition: ' || EXTRACT(YEAR FROM v_pubdate));
  DBMS_OUTPUT.PUT_LINE('Price: R' || TO_CHAR(v_total_cost, 'FM999990.00') || '(VAT included)');
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('No book found for ISBN ' || v_isbn);
END;
/
