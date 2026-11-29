CREATE TABLE stock_batch (
    stock_batch_id NUMBER PRIMARY KEY,
    batch_number   VARCHAR2(50) NOT NULL UNIQUE,
    purchase_date  DATE DEFAULT SYSDATE,
    supplier_name  VARCHAR2(100),
    total_cost     NUMBER(10, 2)
);
CREATE SEQUENCE seq_batch_id START WITH 1 INCREMENT BY 1;
-- procedure

CREATE OR REPLACE PROCEDURE sp_add_stock_batch (
    p_batch_number   IN  VARCHAR2,
    p_purchase_date  IN  DATE DEFAULT SYSDATE,
    p_supplier_name  IN  VARCHAR2,
    p_total_cost     IN  NUMBER,
    p_stock_batch_id OUT NUMBER
) AS
BEGIN
    IF p_batch_number IS NULL OR TRIM(p_batch_number) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Batch number cannot be empty.');
    END IF;

    IF p_supplier_name IS NULL OR TRIM(p_supplier_name) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'Supplier name cannot be empty.');
    END IF;

    IF p_total_cost IS NULL OR p_total_cost < 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Total cost cannot be negative.');
    END IF;

    INSERT INTO STOCK_BATCH (
        STOCK_BATCH_ID,
        BATCH_NUMBER,
        PURCHASE_DATE,
        SUPPLIER_NAME,
        TOTAL_COST
    ) VALUES (
        seq_batch_id.NEXTVAL,
        TRIM(p_batch_number),
        NVL(p_purchase_date, SYSDATE),
        TRIM(p_supplier_name),
        p_total_cost
    )
    RETURNING STOCK_BATCH_ID INTO p_stock_batch_id;
END sp_add_stock_batch;
/