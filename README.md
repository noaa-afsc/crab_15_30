# Reevaluating the effects of tow-duration on bottom-trawl survey catch rates for eastern Bering Sea crabs

**Authors:** Sean K. Rohan, Rebecca Haehn-Tam, Emily R. Ryznar, W. Christopher Long, Stan Kotwicki

## Overview

This repository contains code and data for an analysis comparing numerical catch rates for commercial crab species (snow crab, Tanner crab, and red king crab) between 15- and 30-minute bottom trawl survey tows in the eastern Bering Sea.

## Repository Structure

```text
├── 0_run.R                     # Script that executes analysis in sequence
├── ##_[file].R                 # Sequential data preparation and analysis scripts
├── data/                       # Raw and formatted survey datasets
│   ├── *.txt                   # Archived data files from Somerton et al. (2002)
│   ├── somerton_hauls_1998.rds # Prepared haul data from 1998 hauls in Somerton et al (2002)
│   ├── cpue_1998.rds           # Prepared CPUE data from 1998 hauls in Somerton et al (2002)
│   └── cpue_other.rds          # Prepared CPUE data from 1995 (Goddard, 1997) and 2021-2024 hauls
├── output/                     # Model outputs and predictions
│   ├── README_output_files.txt # Description of output files
│   ├── Output structure.docx   # Additional description of output files
│   └── *.rda                   # Model fits and predictions for models fit to subsets of data
└── plots/                      # Figures, tables, and model diagnostic plots
```

## References

Goddard, P.D., 1997. The effects of tow duration and subsampling on CPUE, species composition and length distributions of bottom trawl survey catches. University of Washington. [Link](https://digital.lib.washington.edu/researchworks/handle/1773/5398)
Somerton, D.A., Otto, R.S., Syrjala, S.E., 2002. Can changes in tow duration on bottom trawl surveys lead to changes in CPUE and mean size? Fish. Res. 55, 63–70. DOI: [10.1016/S0165-7836(01)00293-4](https://doi.org/10.1016/S0165-7836(01)00293-4)