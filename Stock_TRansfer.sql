CREATE TABLE stock_transfer (
    transfer_id    NUMBER PRIMARY KEY,
    item_id        NUMBER REFERENCES stock_batch_item (item_id),
    from_location  VARCHAR2(100),
    to_location    VARCHAR2(100),
    transfer_date  DATE DEFAULT SYSDATE,
    quantity       NUMBER
);

CREATE SEQUENCE seq_stock_transfer_id START WITH 1 INCREMENT BY 1;
 
--procedure

CREATE OR REPLACE PROCEDURE sp_transfer_stock (
    p_from_location_id  IN  NUMBER,
    p_to_location_id    IN  NUMBER,
    p_item_type         IN  VARCHAR2,
    p_quantity          IN  NUMBER,
    p_transfer_date     IN  DATE DEFAULT SYSDATE,
    p_stock_transfer_id OUT NUMBER
) AS
    v_from_count NUMBER;
    v_to_count   NUMBER;
    v_item_type  VARCHAR2(100);
BEGIN
    -- 1. Check karein ke dono locations di gayi hain ya nahi
    IF p_from_location_id IS NULL OR p_to_location_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20020, 'Source and destination locations cannot be null.');
    END IF;

    -- 2. Same location par transfer rokne ka check
    IF p_from_location_id = p_to_location_id THEN
        RAISE_APPLICATION_ERROR(-20021, 'Source and destination locations must be different.');
    END IF;

    -- 3. Check karein ke FROM_LOCATION exist karti hai ya nahi
    SELECT COUNT(*)
    INTO v_from_count
    FROM LOCATION
    WHERE LOCATION_ID = p_from_location_id;

    IF v_from_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20022, 'Source location does not exist.');
    END IF;

    -- 4. Check karein ke TO_LOCATION exist karti hai ya nahi
    SELECT COUNT(*)
    INTO v_to_count
    FROM LOCATION
    WHERE LOCATION_ID = p_to_location_id;

    IF v_to_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20023, 'Destination location does not exist.');
    END IF;

    -- 5. Item type aur quantity validate karein
    v_item_type := TRIM(p_item_type);
    IF v_item_type IS NULL THEN
        RAISE_APPLICATION_ERROR(-20024, 'Item type cannot be empty.');
    END IF;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20025, 'Transfer quantity must be greater than zero.');
    END IF;

    -- 6. Transfer record insert karein aur nayi ID wapas lein
    INSERT INTO STOCK_TRANSFER (
        STOCK_TRANSFER_ID,
        FROM_LOCATION_ID,
        TO_LOCATION_ID,
        ITEM_TYPE,
        QUANTITY,
        TRANSFER_DATE
    ) VALUES (
        seq_transfer_id.NEXTVAL,
        p_from_location_id,
        p_to_location_id,
        v_item_type,
        p_quantity,
        NVL(p_transfer_date, SYSDATE)
    )
    RETURNING STOCK_TRANSFER_ID INTO p_stock_transfer_id;
END sp_transfer_stock;
/

