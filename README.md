# Chicken Gut Microbiome Analysis

### Overview
This repository contains the statistical analysis workflows for comparing the gut microbiome of broiler and layer chickens using 16S rRNA sequencing data. The study includes 15 chicken fecal samples (7 broilers and 8 layers) and examines differences in microbial diversity, taxonomic composition, differential abundance, and predicted microbial functions between the two groups.

### Analysis Workflow
The analysis includes the following steps:
1. Sequence processing and amplicon sequence variant (ASV) inference using DADA2.
2. Taxonomic assignment and construction of phyloseq objects.
3. Microbial community composition analysis.
4. Alpha and beta diversity analysis.
5. Differential abundance analysis using LinDA and fastANCOM.
6. Functional prediction using PICRUSt2.
7. Differential abundance analysis of predicted microbial pathways.

### Software and Dependencies
The analyses were performed using R version 4.3.3 and Jupyter Notebook.

| R Package | Version |
|-----------|---------|
| gtable | 0.3.6 |
| pheatmap | 1.0.13 |
| ALDEx2 | 1.34.0 |
| latticeExtra | 0.6.30 |
| lattice | 0.22.7 |
| zCompositions | 1.5.0.5 |
| survival | 3.8.3 |
| truncnorm | 1.0.9 |
| MASS | 7.3.60.0.1 |
| file2meco | 0.9.1 |
| Rfast | 2.1.0 |
| RcppParallel | 5.1.9 |
| RcppZiggurat | 0.1.8 |
| patchwork | 1.3.2 |
| ggprism | 1.0.7 |
| lubridate | 1.9.4 |
| forcats | 1.0.0 |
| stringr | 1.5.2 |
| purrr | 1.1.0 |
| tidyr | 1.3.1 |
| tidyverse | 2.0.0 |
| tibble | 3.3.0 |
| ggpicrust2 | 2.5.17 |
| readr | 2.1.5 |
| RColorBrewer | 1.1.3 |
| vegan | 2.7.1 |
| permute | 0.9.8 |
| ggrepel | 0.9.6 |
| ggvenn | 0.1.10 |
| grid | 4.3.3 |
| dplyr | 1.1.4 |
| ggpubr | 0.6.1 |
| readxl | 1.4.5 |
| fastANCOM | 0.0.4 |
| MicrobiomeStat | 1.2 |
| ggplot2 | 3.5.2 |
| Biostrings | 2.70.1 |
| GenomeInfoDb | 1.38.1 |
| XVector | 0.42.0 |
| IRanges | 2.36.0 |
| S4Vectors | 0.40.2 |
| stats4 | 4.3.3 |
| BiocGenerics | 0.48.1 |
| phyloseq | 1.46.0 |
| dada2 | 1.30.0 |
| Rcpp | 1.1.0 |
| repr | 1.1.7 |
| stats | 4.3.3 |
| graphics | 4.3.3 |
| grDevices | 4.3.3 |
| utils | 4.3.3 |
| datasets | 4.3.3 |
| methods | 4.3.3 |
| base | 4.3.3 |

### Repository Structure

| Directory | Description |
|-----------|-------------|
| `notebooks/` | Jupyter notebooks for microbiome data processing and statistical analysis. |
| `scripts/` | Scripts for sequencing data processing and functional prediction. |
| `metadata/` | Sample metadata used in the analysis. |
| `results/` | Analysis outputs, figures, and tables. |
| `README.md` | Project overview, analysis workflow, software dependencies, and instructions. |

### Contact
Project Maintainer: Zeyang Shen, Yuchi Liu, Lillian L.Brown

Email: zeyang.shen@wsu.edu; yuchi.liu@wsu.edu; lillian.l.brown@wsu.edu

Institution: Washington State University


























