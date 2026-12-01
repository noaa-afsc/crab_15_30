library(nortest)
library(xlsx)
library(glmmTMB)
library(DHARMa)
library(ggplot2)
library(dplyr)
library(xlsx)
library(akgfmaps) # github.com/afsc-gap-products/akgfmaps
library(shadowtext)
library(ggthemes)
library(scales)
library(ggpp)
library(stringr)

# Prep data- includes use of AFSC oracle connections; cannot run this without connection
source(here::here("00_get_somerton_2002_data.R"))
source(here::here("01_prep_data.R"))


# Analyses and figure generation
source(here::here("02_make_map.R"))
source(here::here("03_fishing_power_analysis.R"))
source(here::here("04_make_figs_tables.R"))

# Make ordinary least squares regression results table
source(here::here("05_make_ols_table.R"))


# Verify that we can replicate Somerton's results from archived files
source(here::here("99_replicate_somerton_2002.R"))
