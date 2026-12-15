# Launch Customer Metrics

## Customer Profile

- Customer: Brightwave Electronics
- Shipper ID: SHP03
- Transport mode: Air
- Business focus: Reliability
- Freshness target: 5 minutes
- Reliability target: 98% on every lane
- Monthly budget: $120
- Analysis period: October 2026

## Delay and Reliability per Lane

| Mode | Origin | Destination | Trade Lane | Shipments | Avg Delay (Hours) | On-Time Rate | Target | Status |
|---|---|---|---|---:|---:|---:|---:|---|
| AIR | SIN | LHR | Asia-Europe | 61 | 0.7 | 100% | 98% | PASS |
| AIR | DXB | FRA | Middle East-Europe | 58 | 1.8 | 100% | 98% | PASS |
| AIR | PVG | ORD | Transpacific | 70 | 1.3 | 100% | 98% | PASS |

## Findings

- Total matched shipments: 189.
- All three lanes exceed the reliability target.
- Overall observed on-time rate: 100%.
- Middle East-Europe has the highest average delay.
- Asia-Europe has the lowest average delay.
- No analysed lane currently misses the target.
- BigQuery dry-run estimate: 126,212 bytes.

## Business Implications

Brightwave Electronics relies on timely air freight
to meet scheduled product launches.

Although all analysed lanes meet the contractual
reliability target, the platform should proactively
monitor shipment delays and provide updates within
five minutes.

The architecture must remain within the monthly
budget of $120.

## Methodology and Limitations

Bookings were joined with schedules using schedule_id.
The course SQL defines on-time arrival using an
hour-based DATETIME_DIFF of no more than 24 hours.

Unmatched bookings are excluded. Results are based
on simulated October 2026 data and do not guarantee
future carrier reliability.
