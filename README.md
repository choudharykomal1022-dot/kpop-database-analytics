# K-Pop Market & Corporate Portfolio Analytics (SQL)

## Project Overview
This project establishes an enterprise-grade relational database layout to evaluate commercial data across the K-pop industry.

## Database Architecture
- **Normalized Schema:** Deconstructed flat-file CSV structures into highly efficient relational entities (`companies` $\rightarrow$ `kpop_groups`) using foreign key constraints.
- **Automated Data Pipelines:** Engineered dynamic data-harvesting insertion techniques to map textual metrics to numeric primary key relations automatically.

## Core Business Analytics
1. **Sales Efficiency Ratio:** Highlights fan-base monetization power relative to digital stream reach.
2. **Agency Dominance Metrics:** Measures total corporate market share footprint by aggregate sales and Perfect All-Kills (PAKs).
3. **Risk Profile Analysis:** Compares historical trajectories between active and legacy portfolios.

## Data Source & Provenance
The raw records powering this analytics engine were sourced from the **[K-pop Astrology: Debut Charts & Success](https://www.kaggle.com/datasets/carolinacanchila/k-pop-astrology-debut-charts-and-success)** dataset hosted on Kaggle.

- **Original Scope:** Contains comprehensive business tracking, streaming metrics, and debut schedules for 120 foundational K-pop groups.
- **Core Performance Metrics:** The dataset features aggregated real-world career data including Perfect All-Kills (PAKs), official television music show wins, lifetime physical album sales, and organic YouTube channel reach.
