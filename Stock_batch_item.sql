CREATE TABLE stock_batch_item (
    item_id        NUMBER PRIMARY KEY,
    item_name      VARCHAR2(100),
    quality        VARCHAR2(50),
    item_condition VARCHAR2(100)
);
ALTER TABLE stock_batch_item ADD batch_id NUMBER REFERENCES stock_batch (batch_id);
CREATE SEQUENCE seq_stock_batch_item_id START WITH 1 INCREMENT BY 1;

--procedure
CREATE OR REPLACE PROCEDURE sp_add_stock_batch_item (
    p_stock_batch_id      IN  NUMBER,
    p_item_type           IN  VARCHAR2,
    p_item_name           IN  VARCHAR2,
    p_quantity            IN  NUMBER,
    p_unit_price          IN  NUMBER,
    p_stock_batch_item_id OUT NUMBER
) AS
    v_batch_count NUMBER;
    v_item_type   VARCHAR2(100);
    v_item_name   VARCHAR2(200);
BEGIN
    -- 1. Check karein ke parent STOCK_BATCH exist karta hai ya nahi
    IF p_stock_batch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010, 'Stock batch ID cannot be null.');
    END IF;

    SELECT COUNT(*)
    INTO v_batch_count
    FROM STOCK_BATCH
    WHERE STOCK_BATCH_ID = p_stock_batch_id;

    IF v_batch_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Invalid stock batch ID: parent batch does not exist.');
    END IF;

    -- 2. String fields ko trim aur validate karein
    v_item_type := TRIM(p_item_type);
    IF v_item_type IS NULL THEN
        RAISE_APPLICATION_ERROR(-20012, 'Item type cannot be empty.');
    END IF;

    v_item_name := TRIM(p_item_name);
    IF v_item_name IS NULL THEN
        RAISE_APPLICATION_ERROR(-20013, 'Item name cannot be empty.');
    END IF;

    -- 3. Quantity aur unit price validate karein
    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20014, 'Quantity must be greater than zero.');
    END IF;

    IF p_unit_price IS NULL OR p_unit_price < 0 THEN
        RAISE_APPLICATION_ERROR(-20015, 'Unit price cannot be negative.');
    END IF;

    -- 4. Row insert karein aur nayi item ID wapas lein
    INSERT INTO STOCK_BATCH_ITEM (
        STOCK_BATCH_ITEM_ID,
        STOCK_BATCH_ID,
        ITEM_TYPE,
        ITEM_NAME,
        QUANTITY,
        UNIT_PRICE
    ) VALUES (
        seq_batch_item_id.NEXTVAL,
        p_stock_batch_id,
        v_item_type,
        v_item_name,
        p_quantity,
        p_unit_price
    )
    RETURNING STOCK_BATCH_ITEM_ID INTO p_stock_batch_item_id;
END sp_add_stock_batch_item;
/