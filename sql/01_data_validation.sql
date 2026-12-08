SELECT COUNT(*) AS total_records FROM vendor_shipments;


SELECT COUNT(*) AS total_columns
FROM pragma_table_info('vendor_shipments');


SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT ID) AS unique_ids,
    COUNT(*) - COUNT(DISTINCT ID) AS difference
FROM vendor_shipments;

PRAGMA table_info(vendor_shipments);

SELECT
    ID,
    "Scheduled Delivery Date",
    "Delivered to Client Date",
    typeof("Line Item Value") AS value_type,
    typeof(Delay_Days) AS delay_type,
    typeof(On_Time_Flag) AS flag_type
FROM vendor_shipments
LIMIT 5;