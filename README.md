# Population time series analysis in R

This repository demonstrates coding proficiency in R and my approach to documenting data workflows. It uses an example host–parasitoid population time-series dataset to show how biological data can be imported, checked, summarised, visualised and analysed in a reproducible way.

The example is based on the type of ecological data I have worked with during my postdoctoral research.  The dataset included here is simulated for demonstration uses.

## This is used to demonstrate skills in data science: 

- Data import, checking and cleaning in R
- Clear project structure and workflow
- Use of tidyverse-style data manipulation
- Visualisation of time-series data
- Summary statistics across treatments and replicates
- Simple autoregressive modelling 
- Export of figures and tables 
- Code documentation and file organisation

## Repository structure

```text
.
├── README.md
├── scripts/
│   └── 01_host_population_dynamics.R
├── data/
│   ├── population_timeseries.csv
│   └── README.md
├── outputs/
│   ├── figures/
│   └── tables/
├── docs/
│   └── analysis_notes.md
├── .gitignore
└── LICENSE
```

## How to run the analysis

1. Clone or download this repository.
2. Open the project folder in RStudio or another R environment.
3. Install the required packages if needed:

```r
install.packages(c("tidyverse", "broom"))
```

4. Run:

```r
source("scripts/01_host_population_dynamics.R")
```

The reads the example dataset, performs basic checks and summaries, produces figures and tables, and saves outputs in the `outputs/` folder.

## Data description

The dataset contains simulated population time-series data with the following columns:

| Column | Description |
|---|---|
| `treatment` | Experimental treatment group |
| `replicate` | Replicate population ID |
| `generation` | Time step / generation |
| `temperature_c` | Simulated temperature in degrees Celsius |
| `host_density` | Simulated host population density |
| `parasitoid_density` | Simulated parasitoid population density |

## Documentation and reproducibility

The code is organised into sections so that each step can be followed from raw data import through to final outputs. Outputs are saved automatically, and the script records package/session information to support reproducibility.

## Notes on data use

The included dataset is simulated for demonstration purposes.
