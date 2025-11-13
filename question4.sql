SET SERVEROUTPUT ON;
SET VERIFY OFF;

ACCEPT order_no PROMPT 'Enter value for order_no: ';

DECLARE
  TYPE my_rec_type IS RECORD(
    v_customerno   BK_CUSTOMERS.CUSTOMERNO%TYPE,
    v_firstname    BK_CUSTOMERS.FIRSTNAME%TYPE,
    v_lastname     BK_CUSTOMERS.LASTNAME%TYPE
  );

  v_rec           my_rec_type;
  v_item_count    NUMBER;
  v_quantity_sum  NUMBER;
  v_retail_sum    NUMBER;

  v_order_no      BK_ORDERS.ORDERNO%TYPE := &order_no;
BEGIN
  SELECT c.CUSTOMERNO, c.FIRSTNAME, c.LASTNAME,
         COUNT(oi.ISBN) AS item_count,
         SUM(oi.QUANTITY) AS quantity_sum,
         SUM(oi.QUANTITY * s.RETAIL) AS retail_sum
    INTO v_rec, v_item_count, v_quantity_sum, v_retail_sum
    FROM BK_CUSTOMERS c
    JOIN BK_ORDERS d       ON d.CUSTOMERNO = c.CUSTOMERNO
    JOIN BK_ORDER_ITEMS oi ON oi.ORDERNO   = d.ORDERNO
    JOIN BK_BOOKS b        ON b.ISBN       = oi.ISBN
    JOIN BK_COSTS s        ON s.ISBN       = b.ISBN
   WHERE d.ORDERNO = v_order_no
   GROUP BY c.CUSTOMERNO, c.FIRSTNAME, c.LASTNAME;

  DBMS_OUTPUT.PUT_LINE('Summary of order:');
  DBMS_OUTPUT.PUT_LINE('Customer: ' || v_rec.FIRSTNAME || ' ' || v_rec.LASTNAME);
  DBMS_OUTPUT.PUT_LINE('No of item(s): ' || v_item_count);
  DBMS_OUTPUT.PUT_LINE('Quantity of item(s) in the order: ' || v_quantity_sum);
  DBMS_OUTPUT.PUT_LINE('Total value of order: R' || TO_CHAR(v_retail_sum, 'FM9999990.00'));
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('No order found for order_no ' || v_order_no);
END;
/
