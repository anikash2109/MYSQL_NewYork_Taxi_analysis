📊 NYC Taxi Data Analysis – Insights


1. Overall Performance
Total Trips: 36,363
Total Revenue: $1,022,756.5
Average Fare per Trip: $19.8

👉 This indicates a high-volume transportation dataset with consistent revenue generation per trip.

2. Demand Trends
The dataset shows high trip frequency during early hours of the day.
Trips are distributed across multiple timestamps, but peak clustering appears in specific hourly intervals.
Example:
Around early morning (1 AM range), trips exceed 100+ per time slot.

👉 This suggests:

Continuous demand (not just peak hours)
Likely urban mobility behavior (NYC-type environment)
3. Payment Behavior
Card Users (payment_type = 1):
Average Tip: $4.4
Cash Users (payment_type = 2):
Average Tip: $0

👉 Key Insight:

Card users contribute significantly to tip revenue
Cash transactions result in no recorded tip data

👉 Business Meaning:

Digital payments drive additional revenue via tips
4. Location Analysis
🚕 Trips by Borough
Manhattan: 32,245 trips
Queens: 2,868 trips
Brooklyn: 581 trips
Others: minimal

👉 Insight:

Manhattan dominates taxi demand (~90% of trips)
💰 Revenue by Borough
Manhattan: $804,450
Queens: $173,250
Brooklyn: $17,599
Others: negligible

👉 Insight:

Revenue distribution strongly follows trip volume
Manhattan is the primary revenue driver
📍 Top Pickup Locations
LocationID 79 → 1,720 trips
LocationID 132 → 1,703 trips
LocationID 48 → 1,690 trips

👉 Insight:

A few zones contribute heavily to pickup demand concentration
5. Trip Distance Analysis
Average trip distances range around:
2.5 km – 3.8 km

👉 Insight:

Majority of trips are short-distance urban rides
Supports:
city commuting
short travel patterns
6. Trip Category Distribution
Short Trips (< 3 km): 22,180
Medium Trips (3–5 km): 6,150
Long Trips (> 5 km): 8,033

👉 Insight:

Short trips dominate (~60%+)
Taxi usage is primarily for short-distance travel
7. Revenue Trends
📅 Top Revenue Day
2023-01-01 generated:
$1,021,623 revenue (highest)

👉 Insight:

Extremely high revenue spike on a single day
Possible reasons:
holiday (New Year)
surge pricing
higher demand
📉 Revenue Change Over Time
Large drop after peak day:
From ~$1M → very low values

👉 Insight:

Strong day-to-day volatility
Indicates:
event-driven demand
seasonal spikes
8. Zone-Level Performance
Top zone per borough identified using ranking
Highest revenue zones are concentrated in high-demand boroughs (especially Manhattan)

👉 Insight:

Revenue is not evenly distributed

Few zones dominate earnings

9. Key Observations
Manhattan is the core business hub
Short trips form majority → high volume, lower distance
Card payments significantly increase revenue through tips
Revenue spikes are event-driven (e.g., New Year)
Demand is concentrated in specific zones

10. Anomalies & Business Signals (VERY IMPORTANT 🔥)
Some short-distance trips show relatively high fares
Significant difference in tipping behavior between payment types
Large revenue fluctuation across days

👉 Possible explanations:

Surge pricing
traffic conditions
special events
pricing inconsistencies
🧠 Final Business Conclusion

This dataset highlights a highly concentrated urban taxi ecosystem where:

Demand is centered in Manhattan
Short-distance trips dominate usage
Digital payments drive additional revenue
Revenue patterns are influenced by time-based events

👉 From a business perspective:

Focus areas should be:
optimizing high-demand zones
encouraging digital payments
analyzing pricing inconsistencies
planning for event-based demand spikes