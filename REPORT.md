# Website Performance Report: Google Merchandise Store, US

| | |
|---|---|
| **Prepared for** | Head of Marketing, US |
| **Period covered** | October 1 to December 31, 2016 |
| **Status** | Work in progress: sections 1 to 4 drafted, sections 5 and 6 pending |
| **Last updated** | December 28, 2026 |

## 1. Executive summary

The marketing team needs to know which acquisition channels drive sales, and to be able to prove it to leadership.
This report builds towards that answer. The findings so far describe when customers visit and when they buy:

- **Traffic is concentrated on working days** and drops at the weekend. Tuesday has the most sessions, counting days
  in UTC.
- **About 3 in every 100 sessions end in a purchase:** 3,020 conversions from 99,099 sessions (3.05%).
- **The busiest day is not the one that converts best.** Monday shows the highest conversion rate and the weekend
  the lowest *(preliminary, see section 4.2)*.

The comparison between channels, which answers the main business question, is still to come (section 5).

## 2. Objective and scope

**Business question:** between October 1 and December 31, 2016, which acquisition channels have the highest and
lowest conversion rate, and how much revenue does each one bring?

| Term | Definition used in this report |
|------|--------------------------------|
| Session | One visit to the website, identified by visitor ID + visit ID |
| Conversion | A session with at least one purchase |
| Conversion rate | Conversions ÷ sessions |

The full framing (stakeholder, KPIs and their purpose) is in [Phase 1](01-framing-the-problem/).

## 3. Data and data quality

The analysis uses three monthly files of US website sessions, combined into a single table.

| Month | Rows |
|-------|-----:|
| October 2016 | 31,118 |
| November 2016 | 30,248 |
| December 2016 | 37,735 |
| **Total** | **99,101** |

| Check | Result | Decision |
|-------|--------|----------|
| Do the row counts match the source files? | Yes, 99,101 rows | None needed |
| Are there sessions without a visit ID? | None | None needed |
| Does the visit ID identify a session on its own? | No, some are repeated | Combine visitor ID and visit ID into one session key |
| Is the combined key unique? | All but 2 keys, which appear twice each | Keep all rows and count each key as one session |

### Time zone

The timestamps are stored in UTC. Two time zones appear in this report, each for a reason:

| Where | Time zone | Why |
|-------|-----------|-----|
| Repeated keys (this section) | Pacific Time | The source files appear to be cut at midnight Pacific Time, so the split is only visible in that zone |
| Results by day (section 4) | UTC | One fixed zone for every query, with no change for daylight saving time |

Totals for the whole period do not depend on the time zone. Results by day do: see section 7.

### Repeated keys

The two repeated keys belong to visits that started minutes before midnight, Pacific Time, on the last day of a
month. This is consistent with the analytics tool splitting a visit in two when the date changes, so they are not
loading errors. The dataset therefore contains **99,099 unique sessions**.

*Queries: [database setup and load](02-data-strategy-collection/sql/01_setup_and_load.sql) ·
[data exploration](03-data-preparation-exploration/sql/02_data_exploration.sql)*

## 4. Findings

### 4.1 Website engagement by day

**Question:** when do customers visit the website?

![Bar chart of unique sessions by day of the week. Tuesday is highest with 17,343 and Sunday lowest with 9,599.](assets/sessions_by_weekday.png)

| Day (UTC) | Sessions |
|-----------|---------:|
| Monday | 15,794 |
| Tuesday | 17,343 |
| Wednesday | 16,217 |
| Thursday | 15,223 |
| Friday | 14,514 |
| Saturday | 10,409 |
| Sunday | 9,599 |

**Conclusion:** traffic peaks on Tuesday and falls steadily until the weekend.

> **Pending:** line chart of sessions by date, to show how traffic evolves over the three months.

*Query: [engagement by day](04-modeling-analysis/sql/03_business_insights.sql)*

### 4.2 Engagement and monetization by day

**Question:** are the busiest days also the ones that sell the most?

Across the whole period, 3,020 of 99,099 sessions ended in a purchase, a conversion rate of **3.05%**.

**Conclusions** *(preliminary)*

- Monday has the highest conversion rate, although Tuesday brings more visits.
- The weekend is weakest on both counts: fewer visits, and fewer of them end in a purchase.

> **Pending:** table and chart by day of the week. The order above comes from a run in a different time zone from the
> rest of the report, so the exact rates will be added once the UTC figures are available.

*Query: [engagement and monetization by day](04-modeling-analysis/sql/03_business_insights.sql)*

## 5. Next sections

- Engagement and monetization by device
- Engagement and monetization by region
- Retention: new and returning visitors
- Acquisition: visits that leave after one page
- Acquisition and monetization by channel, **which answers the main business question**

## 6. Recommendations

To be written once the channel analysis is complete.

## 7. Limitations

- **No cost data.** The report can show which channel sells more, not which one is more profitable.
- **Days are in UTC, not in US local time.** A day in UTC ends at 4 or 5 p.m. Pacific Time, so evening visits in the US
  count towards the following day. The drop at the weekend is large, but the order of Monday and Tuesday could change
  in local time and should be confirmed before acting on it.
- **The first and last days are partial in UTC.** The data appears to be cut by Pacific Time dates, so in UTC the
  last hours of December 31 fall on January 1, 2017.
- **One quarter only.** October to December includes the holiday season and may not represent the rest of the year.
- **Patterns, not causes.** The data shows when customers visit and buy, but does not explain why.

---

*Portfolio project based on the public Google Merchandise Store sample dataset. It was not commissioned by Google.*
