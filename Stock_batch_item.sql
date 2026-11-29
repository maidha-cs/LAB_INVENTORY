CREATE TABLE stock_batch_item (
    item_id        NUMBER PRIMARY KEY,
    item_name      VARCHAR2(100),
    quality        VARCHAR2(50),
    item_condition VARCHAR2(100)
);
ALTER TABLE stock_batch_item ADD batch_id NUMBER REFERENCES stock_batch (batch_id);
CREATE SEQUENCE seq_stock_batch_item_id START WITH 1 INCREMENT BY 1;
-- procedure created 
CREATE OR REPLACE PROCEDURE sp_add_stock_batch_item (
    p_stock_batch_id IN  NUMBER,
    p_item_name      IN  VARCHAR2,
    p_quality        IN  VARCHAR2 DEFAULT NULL,
    p_item_condition IN  VARCHAR2 DEFAULT NULL,
    p_item_id        OUT NUMBER
) AS
BEGIN
    IF p_stock_batch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Stock Batch ID cannot be null.');
    END IF;

    IF p_item_name IS NULL OR TRIM(p_item_name) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'Item name cannot be empty.');
    END IF;

    INSERT INTO STOCK_BATCH_ITEM (
        ITEM_ID,
        STOCK_BATCH_ID,
        ITEM_NAME,
        QUALITY,
        ITEM_CONDITION
    ) VALUES (
        seq_stock_batch_item_id.NEXTVAL,
        p_stock_batch_id,
        TRIM(p_item_name),
        p_quality,
        p_item_condition
    )
    RETURNING ITEM_ID INTO p_item_id;
END sp_add_stock_batch_item;
/
