# Reevaluating the effects of tow-duration on bottom-trawl survey catch rates for eastern Bering Sea crabs

**Authors:** Sean K. Rohan, Rebecca Haehn-Tam, Emily R. Ryznar, W. Christopher Long, Stan Kotwicki

## Overview

This repository contains code and data for an analysis comparing numerical catch rates for commercial crab species (snow crab, Tanner crab, and red king crab) between 15- and 30-minute bottom trawl survey tows in the eastern Bering Sea.

## Repository Structure

```text
├── 0_run.R          # Master script that executes analysis scripts in sequence
├── ##_[file].R      # Sequential data preparation and analysis scripts
├── data/            # Raw and formatted survey datasets
│   ├── *.txt
│   ├── somerton_hauls_1998.rds
│   ├── cpue_1998.rds
│   └── cpue_other.rds
├── output/          # Model outputs and predictions
│   ├── README_output_files.txt
│   └── Output structure.docx
└── plots/           # Figures, tables, and model diagnostic plots