CREATE OR REPLACE VIEW vw_stock_location_overview AS
SELECT
    sb.stock_batch_id,
    sb.batch_number,
    sb.supplier_name,
    sb.purchase_date      AS batch_date,
    sbi.item_id,
    sbi.item_name,
    sbi.stock_batch_id    AS item_batch_id,
    st.transfer_id,
    st.from_location,
    st.to_location,
    st.transfer_date,
    loc.location_id,
    loc.location_name,
    loc.location_type,
    loc.building,
    loc.floor
FROM stock_batch sb
FULL OUTER JOIN stock_batch_item sbi
    ON sb.stock_batch_id = sbi.stock_batch_id
FULL OUTER JOIN stock_transfer st
    ON sbi.item_id = st.item_id
LEFT JOIN location loc
    ON UPPER(TRIM(st.to_location)) = UPPER(TRIM(loc.location_name))
    OR TRIM(st.to_location) = TO_CHAR(loc.location_id);