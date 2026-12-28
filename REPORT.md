# Website Performance Report: Google Merchandise Store, US

| | |
|---|---|
| **Prepared for** | Head of Marketing, US |
| **Period covered** | October 1 to December 31, 2016 |
| **Time zone** | Pacific Time (US) |
| **Status** | Work in progress: sections 1 to 4 drafted, sections 5 and 6 pending |
| **Last updated** | December 28, 2026 |

## 1. Executive summary

The marketing team needs to know which acquisition channels drive sales, and to be able to prove it to leadership.
This report builds towards that answer. The findings so far describe when customers visit and when they buy:

- **Traffic grows for the holiday season.** Sessions rise from late November, peak on Monday, December 19, and fall
  before Christmas.
- **Traffic is concentrated on working days.** An average weekday brings about 1,217 sessions, against 740 on a
  weekend day (39% fewer). Monday and Tuesday are the busiest days.
- **Monday combines high traffic with the best conversion rate:** 3.46%, against 3.05% for the whole period.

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

**Repeated keys.** Both belong to visits that were in progress at midnight, Pacific Time, on the last day of a month
(October 31 and November 30). The visit was recorded in two rows, one in each monthly file, so they are not loading
errors. The dataset therefore contains **99,099 unique sessions**.

**Time zone.** The timestamps are stored in UTC, but the monthly files are cut at midnight Pacific Time: counted in that
zone, the rows of each month match its file exactly. This report counts days in Pacific Time, adjusted for the end of
daylight saving time on November 6. Totals for the whole period are the same in any time zone.

*Queries: [database setup and load](02-data-strategy-collection/sql/01_setup_and_load.sql) ·
[data exploration](03-data-preparation-exploration/sql/02_data_exploration.sql)*

## 4. Findings

### 4.1 Website engagement by day

**Question:** when do customers visit the website?

![Line chart of unique sessions per day. Sessions peak at 2,001 on December 19 and drop to 552 on December 24.](assets/sessions_by_date.png)

**Conclusion:** daily traffic averages about 1,000 sessions in October and November and 1,217 in December. The busiest
day is Monday, December 19 (2,001 sessions), and traffic falls before Christmas. The regular dips are weekends.

![Bar chart of unique sessions by day of the week. Tuesday has 17,055, Monday 17,018 and Saturday, the lowest, 9,910.](assets/sessions_by_weekday.png)

**Conclusion:** Monday and Tuesday are practically tied as the busiest days, and traffic falls
until Saturday. A launch
early in the week reaches more visitors.

*Query: [engagement by day](04-modeling-analysis/sql/03_business_insights.sql) ·
Data: [sessions by date](04-modeling-analysis/results/sessions_by_date.csv)*

### 4.2 Engagement and monetization by day

**Question:** are the busiest days also the ones that sell the most?

![Bar chart of conversion rate by day of the week. Monday is highest with 3.46% and Saturday lowest with 2.33%.](assets/conversion_rate_by_weekday.png)

| Day | Sessions | Conversions | Conversion rate |
|-----|---------:|------------:|----------------:|
| Monday | 17,018 | 589 | 3.46% |
| Tuesday | 17,055 | 507 | 2.97% |
| Wednesday | 15,875 | 472 | 2.97% |
| Thursday | 15,158 | 468 | 3.09% |
| Friday | 14,026 | 457 | 3.26% |
| Saturday | 9,910 | 231 | 2.33% |
| Sunday | 10,059 | 296 | 2.94% |

**Conclusion:** Monday is the strongest day, with about as many visits as Tuesday and 82 more
conversions. Saturday is the weakest,
with the fewest visits and the lowest conversion rate.

*The daily sessions add up to 99,101 because the two visits split at midnight count once on each day.*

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
- **One time zone for the whole country.** Days follow Pacific Time, so for visitors in the east of the US a day in this
  report ends at 3 a.m. local time.
- **One quarter only.** October to December includes the holiday season and may not represent the rest of the year.
- **Patterns, not causes.** The data shows when customers visit and buy, but does not explain why.

---

*Portfolio project based on the public Google Merchandise Store sample dataset. It was not commissioned by Google.*
