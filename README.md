# Manufacturing-Line-Productivity-Analysis
Analysis of manufacturing production efficiency, downtime patterns, operator performance and product performance using PostgreSQL and Power BI.

## Project Overview
This project analyses manufacturing production data to evaluate production efficiency, identify major downtime contributors, compare operator performance, and assess product-level performance.

The objective was to uncover operational inefficiencies and provide data-driven recommendations for improving manufacturing productivity.

## Dashboard Preview

![Manufacturing Dashboard](dashboard_overview.png)

## Tools Used
- **PostgreSQL:** Data cleaning, transformation, querying and analysis.
- **Power BI:** Interactive dashboard development and data visualisation.

## Project Objectives
- Assess actual production time against standard production time.
- Calculate production efficiency and excess production time.
- Identify the most frequent and costly downtime factors.
- Compare production performance across operators.
- Evaluate production volume, efficiency and downtime by product.

## Key Findings
- **Total production batches:** 38
- **Actual production time:** 3,858 minutes
- **Standard production time:** 2,470 minutes
- **Overall production efficiency:** 64.02%
- **Total recorded downtime:** 1,388 minutes

### Downtime Insights
Machine adjustment was the leading downtime factor, accounting for 332 minutes (23.92%). Machine failure and inventory shortage followed with 254 and 225 minutes respectively.

### Operator Performance
Charlie recorded the highest production efficiency at 66.84%, while Mac recorded the lowest at 60.94%. Differences in product assignments and batch volumes were considered when interpreting the results.

### Product Performance
Cola 600 ml recorded the highest production volume, with 15 batches, and the highest total downtime at 494 minutes. Lemon lime recorded the highest production efficiency at 68.05%.

## Dashboard
The Power BI dashboard contains four interactive pages:
1. Production Overview
2. Downtime Analysis
3. Operator Performance
4. Product Performance

## Recommendations
- Improve preventive maintenance and equipment monitoring.
- Strengthen inventory planning.
- Review batch change and coding procedures.
- Monitor production efficiency across products and operators.
- Collect more production data for products with low batch volumes.

## Conclusion
This project demonstrates how SQL and Power BI can be used to transform manufacturing data into meaningful operational insights and support data-driven decision-making.
