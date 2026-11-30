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
    -- 1. Pehla Kaam: Transfer Log Record Karo
    INSERT INTO STOCK_TRANSFER (
        TRANSFER_ID,
        ITEM_ID,
        FROM_LOCATION,
        TO_LOCATION,
        QUANTITY,
        TRANSFER_DATE
    ) VALUES (
        seq_stock_transfer_id.NEXTVAL,
        p_item_id,
        p_from_location,
        p_to_location,
        p_quantity,
        NVL(p_transfer_date, SYSDATE)
    )
    RETURNING TRANSFER_ID INTO p_transfer_id;

    -- 2. Doosra Kaam (Jo Trigger Karta): Master Table Mein Update
    -- (Jaise Item Condition ya Location status change kar dena)
    UPDATE STOCK_BATCH_ITEM
    SET ITEM_CONDITION = 'Transferred to ' || p_to_location
    WHERE ITEM_ID = p_item_id;

END sp_add_stock_transfer;
/