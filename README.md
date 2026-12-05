# IT Service Desk Analytics

## Project Overview

End-to-end analysis of 2,057 IT support tickets using Excel, SQL Server, and Power BI, focusing on SLA compliance, agent performance, customer satisfaction (CSAT), and operational bottlenecks.

## Dataset

- Tickets: 2,057
- Agents: 20
- Merchants: 112
- Period: January 2025 – June 2026

## Tools & Workflow

1. Cleaned and prepared data using Microsoft Excel.
2. Imported CSV files into SQL Server.
3. Validated data quality, relationships, and date formats.
4. Developed analytical SQL queries.
5. Built a relational data model and DAX measures in Power BI.
6. Designed a two-page interactive dashboard:
   - Executive Overview
   - Operational Performance

## Key Findings

| Metric | Value |
|---|---:|
| Total Tickets | 2,057 |
| Closed Tickets | 1,807 |
| Pending Tickets | 250 |
| Closure Rate | 87.85% |
| Average CSAT | 75.21% |
| Response SLA Breaches | 345 |
| Resolution SLA Breaches | 1,037 |
| Resolution SLA Breach Rate | 57.39% |
| Payments & Checkout Breach Rate | 89.28% |
| API Integrations Breach Rate | 77.80% |

SLA breach metrics are based on closed tickets.

## Business Recommendations

1. *Prioritize Payments & API Integrations:* With resolution breach rates of 89.28% and 77.80%, investigate root causes and prioritize specialized technical resources to improve SLA compliance.

2. *Proactive SLA Monitoring:* With 1,037 resolution breaches, introduce automated alerts and escalation workflows to reduce service delays.

3. *Address Recurring Issues:* Investigate Payout Delays (135 tickets), Endpoint Timeout (125), and 3DS Authentication (124). Develop a knowledge base to improve troubleshooting efficiency.

4. *Backlog Management:* Regularly review the 250 pending tickets by urgency, age, and SLA deadlines to reduce ticket accumulation.

5. *Optimize Workload Distribution:* With agent breach rates ranging from 19.63% to 100%, review ticket allocation based on specialization, support tier, workload, and complexity.

6. *Improve Customer Satisfaction:* With an average CSAT of 75.21%, investigate the relationship between customer ratings, response times, and resolution times.

7. *Improve Priority Management:* With average resolution times of 3.51 hours for P1 and 55.61 hours for P4, maintain rapid critical-ticket handling while reviewing aging low-priority tickets.

## Business Value

- Support data-driven decision-making.
- Identify operational improvement opportunities.
- Improve SLA monitoring and resource allocation.
- Support service quality and customer experience management.

## Repository Contents

- CSV datasets
- SQL analytical queries
- Interactive Power BI dashboard (.pbix)
- Dashboard PDF report
- Project documentation and recommendations

## Limitations

This is an independent portfolio project. Recommendations are proposed actions, not implemented or measured improvements. Expected business impacts remain unverified, and descriptive findings do not establish causality.

## Skills Demonstrated

Excel | SQL Server | SQL | DAX | Power BI | Data Cleaning | Data Modeling | Data Analysis | KPI Development | SLA Analysis | Data Visualization | Business Intelligence | Business Analysis
