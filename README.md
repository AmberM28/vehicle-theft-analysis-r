# Milwaukee Kia and Hyundai Vehicle Theft Analysis (R)

**Amber Marquiss**

## Overview
This historical data storytelling project examines reported vehicle theft patterns in Milwaukee and other reporting locations from 2019–2022. It demonstrates R-based data wrangling, coverage validation, comparisons across sources, visualization and executive communication.

The hypothetical business decision is whether manufacturer leaders should consider a six-month Milwaukee theft-prevention partnership. A current proposal would require updated counts and confirmation of available prevention services. No partnership or intervention was conducted in this project.

## Findings from the original analysis
- Milwaukee's reported Kia/Hyundai thefts rose from 207 in 2019 to 6,971 in 2021, before declining to 4,679 in 2022 (32.9% below the peak).
- Kia/Hyundai accounted for 4,679 of 8,056 reported Milwaukee vehicle thefts in 2022 (58.1%).
- In 2022, the separate Motherboard workbook reported 4,621 Milwaukee Kia/Hyundai thefts, versus 4,679 in the Milwaukee CSV. The sources are analyzed separately rather than added together.
- The broader all-make context uses the same 552 complete agency rows in each year. It is not a deduplicated nationwide total.

## Deliverables
- [R Markdown analysis](vehicle_theft_analysis.Rmd) — source preparation, calculations and six visualizations.
- [Executive report (PDF)](reports/vehicle_theft_executive_report.pdf) — original analysis, visuals, caveats and proposed next steps.
- [Source data instructions](data/README.md) — required filenames and available source links.

## Data sources
The original project used three course-supplied CSV files and a separate Motherboard/VICE News workbook. See the [data folder instructions](data/README.md). Sources may overlap and use different reporting definitions; discrepancies are documented. Raw files are not bundled and the exact original CSVs must be obtained separately.

## Analytical workflow
1. Parse dates and annual counts; reshape the wide workbook into reporting-location data.
2. Require 12 observed months for annual city comparisons and four complete years for the fixed agency-row comparison.
3. Analyze counts and shares by city and year, preserving differences between original data sources.
4. Generate a stacked area chart, donut, stacked bars, treemap, area chart and annual line chart.
5. Communicate findings to executives, distinguishing historical evidence from hypothetical recommended action.

## Reproduce
1. Install R and RStudio (or another R Markdown environment).
2. From the repository root, run `source("install_packages.R")` to install the dependencies.
3. Place all four original files in the `data/` folder with the names listed in the data README.
4. Open the R Markdown file in RStudio and knit to HTML, or run `rmarkdown::render("vehicle_theft_analysis.Rmd")` from the repository root. Charts are exported to `visualizations/`.

R, tidyverse (including ggplot2, dplyr, tidyr and readr), readxl, treemapify, scales, knitr and rmarkdown are used.

## Limitations and ethics
Counts and shares describe reported theft composition, not vehicle-owner risk; vehicle registration denominators and repair status are unavailable. Locations are not a representative national sample. Overlapping source counts differ and one agency ID is associated with different agency names; causes are not verified. A decline cannot establish causation or intervention effectiveness. Protect owner and victim information in any future outreach.

## Portfolio notes
Adapted from original graduate coursework. The report was converted to PDF with its original charts and data provenance intact. The R Markdown title and paths were updated for portability; the calculations were preserved. R execution against the original four files has not been verified after cleanup.
