SELECT
    COUNT(*) AS total_line_items,
    COUNT(DISTINCT Vendor) AS total_vendors,
    COUNT(DISTINCT "ASN/DN #") AS shipment_references
FROM vendor_shipments;


SELECT
    ID,
    Vendor,
    "Scheduled Delivery Date",
    "Delivered to Client Date",
    Delay_Days AS excel_delay,
    JULIANDAY("Delivered to Client Date")
        - JULIANDAY("Scheduled Delivery Date")
        AS sql_delay
FROM vendor_shipments
LIMIT 10;


SELECT COUNT(*) AS delay_mismatches
FROM vendor_shipments
WHERE
    JULIANDAY("Delivered to Client Date")
    - JULIANDAY("Scheduled Delivery Date")
    IS NOT Delay_Days;
	
SELECT
    CASE
        WHEN JULIANDAY("Delivered to Client Date")
           < JULIANDAY("Scheduled Delivery Date")
            THEN 'Early'

        WHEN JULIANDAY("Delivered to Client Date")
           = JULIANDAY("Scheduled Delivery Date")
            THEN 'On Schedule'

        WHEN JULIANDAY("Delivered to Client Date")
           > JULIANDAY("Scheduled Delivery Date")
            THEN 'Late'

        ELSE 'Invalid Date'
    END AS delivery_status,

    COUNT(*) AS total_records

FROM vendor_shipments
GROUP BY delivery_status;


SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN JULIANDAY("Delivered to Client Date")
              <= JULIANDAY("Scheduled Delivery Date")
            THEN 1
            ELSE 0
        END
    ) AS on_time_records,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN JULIANDAY("Delivered to Client Date")
                  <= JULIANDAY("Scheduled Delivery Date")
                THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS on_time_percentage

FROM vendor_shipments;



WITH delivery_data AS (
    SELECT
        "Line Item Value" AS item_value,

        JULIANDAY("Delivered to Client Date")
        - JULIANDAY("Scheduled Delivery Date")
        AS delay

    FROM vendor_shipments
)

SELECT
    ROUND(AVG(
        CASE
            WHEN delay > 0 THEN delay
            ELSE 0
        END
    ), 2) AS avg_late_days_all,

    ROUND(AVG(
        CASE
            WHEN delay > 0 THEN delay
        END
    ), 2) AS avg_delay_late_only,

    MAX(delay) AS maximum_delay,

    ROUND(SUM(item_value), 2) AS total_value

FROM delivery_data;


WITH delivery_data AS (
    SELECT
        Vendor,
        "Line Item Value" AS item_value,

        JULIANDAY("Delivered to Client Date")
        - JULIANDAY("Scheduled Delivery Date")
        AS delay

    FROM vendor_shipments
)

SELECT
    Vendor,

    COUNT(*) AS total_line_items,

    SUM(CASE
        WHEN delay > 0 THEN 1
        ELSE 0
    END) AS late_deliveries,

    ROUND(
        100.0 * AVG(
            CASE
                WHEN delay <= 0 THEN 1.0
                ELSE 0.0
            END
        ), 2
    ) AS on_time_percentage,

    ROUND(AVG(
        CASE
            WHEN delay > 0 THEN delay
            ELSE 0
        END
    ), 2) AS avg_late_days_all,

    ROUND(AVG(
        CASE
            WHEN delay > 0 THEN delay
        END
    ), 2) AS avg_delay_late_only,

    ROUND(SUM(item_value), 2) AS total_value

FROM delivery_data

GROUP BY Vendor
ORDER BY total_value DESC;