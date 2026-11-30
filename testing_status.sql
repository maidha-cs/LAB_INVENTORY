-- Normal Insert Test
INSERT INTO STATUS (
    STATUS_ID,
    STATUS_NAME,
    DESCRIPTION
) VALUES (
    seq_status_id.NEXTVAL,
    'Active',
    'Device is active and ready for lab use'
);
-- Agar desc Null ho 
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_status('Spare', NULL, v_id);
    DBMS_OUTPUT.PUT_LINE('Inserted ID: ' || v_id);
END;
/
  -- Agar space a jya chaha LEFT YA RIGHT ho
  INSERT INTO STATUS (
    STATUS_ID,
    STATUS_NAME,
    DESCRIPTION
) VALUES (
    seq_status_id.NEXTVAL,
    TRIM('  Retired  '),
    TRIM('  End of useful life  ')
);

-- agar duplicate a jyaa tu 
INSERT INTO STATUS (
    STATUS_ID,
    STATUS_NAME,
    DESCRIPTION
) VALUES (
    seq_status_id.NEXTVAL,
    'Active',
    'Duplicate status test'
);

-- Agaar Status_Name Null ho 
INSERT INTO STATUS (
    STATUS_ID,
    STATUS_NAME,
    DESCRIPTION
) VALUES (
    seq_status_id.NEXTVAL,
    NULL,
    'Missing status name test'
);
-- Agar Status_name Null ho tu
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_status(NULL, 'Null test', v_id);
    DBMS_OUTPUT.PUT_LINE('Inserted ID: ' || v_id);
END;
/


-- sari rows nazar ayaa
SELECT * FROM STATUS ORDER BY STATUS_ID;