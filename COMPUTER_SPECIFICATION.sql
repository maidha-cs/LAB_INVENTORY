CREATE TABLE computer_specification (
    computer_specification_id NUMBER PRIMARY KEY,
    computer_id               NUMBER UNIQUE REFERENCES computer (computer_id),
    ram_size                  VARCHAR2(100),
    processor                 VARCHAR2(100),
    storage_size              VARCHAR2(50)
);

CREATE SEQUENCE seq_spec_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

--proceddure:
CREATE OR REPLACE PROCEDURE sp_add_computer_specification (
    p_computer_id              IN  NUMBER   DEFAULT NULL,
    p_ram_size                 IN  VARCHAR2 DEFAULT NULL,
    p_processor                IN  VARCHAR2 DEFAULT NULL,
    p_storage_size             IN  VARCHAR2 DEFAULT NULL,
    p_computer_specification_id OUT NUMBER
) AS
    v_ram_size     VARCHAR2(100);
    v_processor    VARCHAR2(100);
    v_storage_size VARCHAR2(50);
BEGIN
    v_ram_size     := TRIM(p_ram_size);
    v_processor    := TRIM(p_processor);
    v_storage_size := TRIM(p_storage_size);

    INSERT INTO COMPUTER_SPECIFICATION (
        COMPUTER_SPECIFICATION_ID,
        COMPUTER_ID,
        RAM_SIZE,
        PROCESSOR,
        STORAGE_SIZE
    ) VALUES (
        seq_computer_specification_id.NEXTVAL,
        p_computer_id,
        v_ram_size,
        v_processor,
        v_storage_size
    )
    RETURNING COMPUTER_SPECIFICATION_ID INTO p_computer_specification_id;
END sp_add_computer_specification;
/