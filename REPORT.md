# Website Performance Report: Google Merchandise Store, US

| | |
|---|---|
| **Prepared for** | Head of Marketing, US |
| **Period covered** | October 1 to December 31, 2016 |
| **Time zone** | Pacific Time (US) |
| **Status** | Findings complete; recommendations in draft; queries for sections 4.3 to 4.8 to be added |
| **Last updated** | December 29, 2026 |

## 1. Executive summary

The marketing team needs to know which acquisition channels drive sales, and to be able to prove it to leadership.
The main findings are:

- **Referral is the strongest channel.** It has the highest conversion rate (6.58%) and brings 44% of revenue with 22%
  of sessions.
- **Affiliates and Social barely sell.** They have the lowest conversion rates (0.13% and 0.17%) and together bring
  about 0.2% of revenue.
- **Most visitors do not come back.** Eight in ten visited only once during the quarter.
- **Traffic grows for the holiday season.** Sessions rise from late November, peak on Monday, December 19, and fall
  before Christmas.
- **Traffic is concentrated on working days.** An average weekday brings about 1,217 sessions, against 740 on a
  weekend day (39% fewer). Monday and Tuesday are the busiest days.
- **Monday combines high traffic with the best conversion rate:** 3.46%, against 3.05% for the whole period.
- **Mobile is underused as a sales channel.** It brings 24% of sessions but less than 5% of revenue.
- **Washington and Illinois stand out on mobile.** Together they bring 5% of mobile sessions and 20% of mobile revenue.

**Recommended actions:** grow Referral and fix the first page for Direct visitors, test a mobile campaign in Washington
and Illinois, and run the main weekly promotion on Mondays (section 5).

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

**Time zone.** This report counts days in Pacific Time, because the stakeholder is based in California and the results
should follow the calendar their team works with. It also matches the source: timestamps are stored in UTC, but the
monthly files are cut at midnight Pacific Time, and in that zone the rows of each month match its file exactly. Days are
adjusted for the end of daylight saving time on November 6. Totals for the whole period are the same in any time zone.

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

### 4.3 Engagement and monetization by device

**Question:** which devices bring visits, and which bring revenue?

![Two ring charts with the share of sessions and of revenue by device. Desktop has 71.9% of sessions and 94.4% of revenue, mobile 24.4% and 4.7%, and tablet 3.7% and 0.8%.](assets/sessions_vs_revenue_by_device.png)

| Device | Sessions | Share of sessions | Revenue | Share of revenue | Revenue per session |
|--------|---------:|------------------:|--------:|-----------------:|--------------------:|
| Desktop | 71,237 | 71.9% | $379,647 | 94.4% | $5.33 |
| Mobile | 24,215 | 24.4% | $18,958 | 4.7% | $0.78 |
| Tablet | 3,647 | 3.7% | $3,377 | 0.8% | $0.93 |
| **Total** | **99,099** | **100%** | **$401,982** | **100%** | **$4.06** |

**Conclusion:** one in four visits comes from a mobile phone, but mobile generates less than 5% of revenue. A desktop
visit is worth almost seven times as much. Improving the mobile shopping experience is a clear opportunity: start
with an easier site to use on a phone, a shorter checkout and offers for mobile visitors. A dedicated app is worth
considering only once those changes show results. The data does not explain why mobile sells less, so each change should
be tested.

### 4.4 Mobile engagement and monetization by region

**Question:** which regions stand out among mobile visitors?

![Bar chart comparing the share of mobile sessions and mobile revenue by region. Washington has 1.4% of sessions and 11.2% of revenue; Illinois has 3.2% and 8.8%.](assets/mobile_share_by_region.png)

| Region | Sessions | Share of sessions | Revenue | Share of revenue | Revenue per session |
|--------|---------:|------------------:|--------:|-----------------:|--------------------:|
| California | 4,974 | 20.5% | $6,712 | 35.4% | $1.35 |
| New York | 1,320 | 5.5% | $567 | 3.0% | $0.43 |
| Texas | 995 | 4.1% | $178 | 0.9% | $0.18 |
| Illinois | 766 | 3.2% | $1,673 | 8.8% | $2.18 |
| Washington | 334 | 1.4% | $2,124 | 11.2% | $6.36 |
| Unknown region | 14,270 | 58.9% | $7,062 | 37.3% | $0.49 |
| **All mobile** | **24,215** | **100%** | **$18,958** | **100%** | **$0.78** |

*The five regions with the most mobile sessions, plus sessions without a region. The other regions are included in the total.*

**Conclusion:** Washington and Illinois bring few mobile visits but a large share of mobile revenue, so each visit there is
worth more than average. New York and Texas show the opposite: more visits, little revenue. This makes Washington and
Illinois good candidates for a small regional campaign, to test whether revenue grows with traffic before moving more
budget.

**Limitation:** 59% of mobile sessions have no region, so the real weight of each region could be different. Data
Engineering should review how the region is recorded.

### 4.5 Retention

**Question:** do visitors come back?

![Ring chart of 70,037 visitors. 79.9% visited once and 20.1% visited more than once.](assets/visitors_by_number_of_visits.png)

| Visitor type | Visitors | Share |
|--------------|---------:|------:|
| New | 64,488 | 79.0% |
| Returning | 17,192 | 21.0% |

*A visitor who came for the first time and returned within the quarter counts in both groups (11,643 people), so the two
rows add up to more than the 70,037 individual visitors.*

**Conclusion:** the store attracts new visitors well, but 80% of all visitors came only once during the quarter. The next
step is to give them a reason to return: start with reminder emails and retargeting ads, then test a loyalty programme.

### 4.6 Acquisition

**Question:** how many visits end after a single page?

| Sessions | Bounces | Bounce rate |
|---------:|--------:|------------:|
| 99,099 | 32,203 | 32.5% |

**Conclusion:** one in three visits ends on the first page. This average hides large differences between channels, shown
in the next section.

### 4.7 Acquisition by channel

**Question:** which channels bring visitors who stay?

![Bar chart of bounce rate by channel. Affiliates 50.7%, Direct 46.2%, Social 45.7%, Display 34.3%, Paid Search 33.7%, Organic Search 31.8% and Referral 15.1%.](assets/bounce_rate_by_channel.png)

| Channel | Sessions | Bounce rate | Pages per session | Time on site per session |
|---------|---------:|------------:|------------------:|-------------------------:|
| Organic Search | 39,936 | 31.8% | 5.74 | 190 s |
| Referral | 21,739 | 15.1% | 8.16 | 258 s |
| Direct | 20,726 | 46.2% | 4.74 | 164 s |
| Social | 7,075 | 45.7% | 2.63 | 90 s |
| Paid Search | 6,839 | 33.7% | 5.79 | 177 s |
| Display | 2,005 | 34.3% | 5.25 | 170 s |
| Affiliates | 779 | 50.7% | 2.66 | 126 s |

**Conclusion:** Referral brings the most engaged visitors: they leave least, see the most pages and stay the longest.
Affiliates, Direct and Social lose about half of their visits on the first page, so the pages where those visitors land
should be reviewed first.

### 4.8 Acquisition and monetization by channel

**Question:** which channels have the highest and lowest conversion rate, and how much revenue does each one bring?

![Bar chart of conversion rate by channel. Referral 6.58%, Direct 2.50%, Paid Search 2.31%, Organic Search 2.17%, Display 1.70%, Social 0.17% and Affiliates 0.13%.](assets/conversion_rate_by_channel.png)

![Bar chart comparing the share of sessions and revenue by channel. Referral has 21.9% of sessions and 44.0% of revenue, Direct 20.9% and 31.0%, and Organic Search 40.3% and 20.1%.](assets/sessions_vs_revenue_by_channel.png)

| Channel | Sessions | Conversions | Conversion rate | Revenue | Share of revenue |
|---------|---------:|------------:|----------------:|--------:|-----------------:|
| Referral | 21,739 | 1,431 | 6.58% | $177,011 | 44.0% |
| Direct | 20,726 | 518 | 2.50% | $124,718 | 31.0% |
| Paid Search | 6,839 | 158 | 2.31% | $13,969 | 3.5% |
| Organic Search | 39,936 | 866 | 2.17% | $80,724 | 20.1% |
| Display | 2,005 | 34 | 1.70% | $4,728 | 1.2% |
| Social | 7,075 | 12 | 0.17% | $817 | 0.2% |
| Affiliates | 779 | 1 | 0.13% | $13 | <0.1% |
| **Total** | **99,099** | **3,020** | **3.05%** | **$401,982** | **100%** |

**Conclusion:** Referral has the highest conversion rate and brings the most revenue. Affiliates has the lowest, very
close to Social, and neither brings significant sales. Direct should not be overlooked: almost half of its visits leave
at once, but it still brings 31% of revenue. Organic Search is the largest source of visits and converts below average.

**Limitation:** 85% of Referral sessions do not record which website sent the visitor. Before investing in this channel,
Data Engineering should find out where that traffic comes from.

## 5. Recommendations

Three actions, one for each decision the marketing team can make: which channels to invest in, where to run campaigns and
when. They were chosen by the revenue at stake, how well the data supports them and whether the team can act on them.

### 5.1 Channels: grow Referral and improve Direct

- **Referral: bring more visits.** It already converts at 6.58%, so the goal is volume. First find out which websites send
  the traffic, which is not recorded in 85% of sessions, and then expand partnerships with the ones that sell most.
- **Direct: keep more of the visits it already has.** It brings 31% of revenue, but 46% of its visits leave after one page.
  Review the pages where these visitors land and test improvements.

**Measure:** Referral sessions and conversion rate; Direct bounce rate.

### 5.2 Regions: test a mobile campaign in Washington and Illinois

Mobile visits from these two states are worth more than average: $6.36 and $2.18 per session, against $0.78 for all mobile.
Start small. Together they bring about 1% of the store's total revenue, and 59% of mobile sessions have no region recorded.

**Measure:** mobile revenue per session in both states during the campaign, compared with the weeks before it.

### 5.3 Days: run the main weekly promotion on Mondays

Monday has the best conversion rate (3.46%, against 3.05% overall) and almost as many visits as Tuesday, the busiest day.
The data does not explain why Monday converts better, so treat this as a test.

**Measure:** Monday conversions and conversion rate, compared with the previous Mondays.

### 5.4 Why not the other options

| Option | What the data shows | Why it is not in the top three |
|--------|---------------------|--------------------------------|
| Mobile experience | 24% of sessions, 5% of revenue | Next in line: the gap is large, but the data does not show what stops mobile visitors from buying. It needs a review of the mobile site first |
| Retention | 80% of visitors came only once | The effect of returning visitors on revenue has not been measured yet |
| Organic Search | 40% of sessions, 20% of revenue, 2.17% conversion | Important to maintain, but the data shows no specific problem to fix |
| Paid Search and Display | 5% of revenue together | Without the cost of the ads, there is no way to know if they are profitable |
| Social and Affiliates | 8% of sessions, 0.2% of revenue | They barely sell. No extra investment until there is a clear reason |

## 6. Limitations

- **No cost data.** The report can show which channel sells more, not which one is more profitable.
- **One time zone for the whole country.** Days follow Pacific Time, so for visitors in the east of the US a day in this
  report ends at 3 a.m. local time.
- **One quarter only.** October to December includes the holiday season and may not represent the rest of the year.
- **Patterns, not causes.** The data shows when customers visit and buy, but does not explain why.

---

*Portfolio project based on the public Google Merchandise Store sample dataset. It was not commissioned by Google.*
