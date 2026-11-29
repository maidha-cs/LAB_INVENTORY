CREATE TABLE stock_transfer (
    transfer_id    NUMBER PRIMARY KEY,
    item_id        NUMBER REFERENCES stock_batch_item (item_id),
    from_location  VARCHAR2(100),
    to_location    VARCHAR2(100),
    transfer_date  DATE DEFAULT SYSDATE,
    quantity       NUMBER
);

CREATE SEQUENCE seq_stock_transfer_id START WITH 1 INCREMENT BY 1;
 
 --Prodecure 

 CREATE OR REPLACE PROCEDURE sp_add_stock_transfer (
    p_item_id       IN  NUMBER,
    p_from_location IN  VARCHAR2,
    p_to_location   IN  VARCHAR2,
    p_quantity      IN  NUMBER,
    p_transfer_date IN  DATE DEFAULT SYSDATE,
    p_transfer_id   OUT NUMBER
) AS
BEGIN
    IF p_item_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Item ID cannot be null.');
    END IF;

    IF p_from_location IS NULL OR p_to_location IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'From and To locations are required.');
    END IF;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Quantity must be greater than zero.');
    END IF;

    INSERT INTO stock_transfer (
        transfer_id,
        item_id,
        from_location,
        to_location,
        transfer_date,
        quantity
    ) VALUES (
        seq_stock_transfer_id.NEXTVAL,
        p_item_id,
        TRIM(p_from_location),
        TRIM(p_to_location),
        NVL(p_transfer_date, SYSDATE),
        p_quantity
    )
    RETURNING transfer_id INTO p_transfer_id;
END sp_add_stock_transfer;
/


