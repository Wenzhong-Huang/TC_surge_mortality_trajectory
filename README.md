# Prolonged mortality after tropical cyclone storm surges in coastal cities

This repository contains the core analysis code and source data associated with our study of prolonged mortality risks following tropical cyclone (TC)-induced storm surges in coastal cities.

## Repository contents

| File or directory | Description |
| --- | --- |
| `core_model.R` | Core code for city-specific quasi-Poisson distributed lag modelling. |
| `source_data/Source_Data_Fig2.xlsx` | Overall and region-specific cumulative mortality risk estimates and 95% confidence intervals. |
| `source_data/Source_Data_Fig3.xlsx` | Country/territory-specific cumulative mortality risk estimates and 95% confidence intervals at weeks 12, 33, 53 and 62. |
| `source_data/Source_Data_Fig4.xlsx` | Cumulative mortality risk estimates and 95% confidence intervals stratified by city-level socioeconomic and demographic characteristics. |

## Statistical analysis

Statistical analyses were performed in R (version 4.1.3).

The core analysis script implements the first stage of the two-stage modelling framework using the following R packages:

- `dlnm` (version 2.4.7)
- `splines` (version 4.1.3)
- `mixmeta` (version 1.2.2)

City-specific mortality risks were estimated using quasi-Poisson regression combined with distributed lag models.

The models accounted for long-term trends, seasonality and ambient temperature.

## Data availability

The publicly available datasets used in this study can be accessed from the following sources:

- **TC-induced storm surge inundation data:** https://zenodo.org/records/14547984
- **Historical tropical cyclone tracks (IBTrACS):** https://www.ncei.noaa.gov/products/international-best-track-archive
- **Human Development Index (HDI):** https://globaldatalab.org/
- **Gridded GDP per capita:** https://zenodo.org/records/18429133
- **Gridded population data:** https://www.worldpop.org/

Mortality data were obtained from the Multi-Country Multi-City (MCC) Collaborative Research Network under data-sharing agreements and cannot be publicly redistributed.
