WITH arrivals AS (
  SELECT DISTINCT
    carrier,
    shipment_id,
    DATE(event_time) AS arrival_date
  FROM events
  WHERE event_type = 'ARRIVED'
),
delayed AS (
  SELECT DISTINCT shipment_id
  FROM events
  WHERE event_type = 'DELAYED'
)
SELECT
  a.carrier,
  a.arrival_date,
  COUNT(DISTINCT a.shipment_id) AS shipments_arrived,
  COUNT(DISTINCT d.shipment_id) AS shipments_delayed,
  ROUND(
    1.0 - (
      COUNT(DISTINCT d.shipment_id) * 1.0 /
      COUNT(DISTINCT a.shipment_id)
    ), 3
  ) AS on_time_share
FROM arrivals AS a
LEFT JOIN delayed AS d
  ON a.shipment_id = d.shipment_id
GROUP BY a.carrier, a.arrival_date
