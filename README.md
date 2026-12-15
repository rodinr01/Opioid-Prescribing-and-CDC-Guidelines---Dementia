# Opioid-Prescribing-and-CDC-Guidelines---Dementia
JGIM 2026_Opioid and Gabapentinoid Prescribing in Older Adults with Dementia Before and After the 2016 CDC Opioid Prescribing Guideline 
PMID: 4290043

This repository contains the SAS code used to structure the analytic dataset, generate yearly cohort summaries, and execute the primary analysis across 6 specification runs (varying included study years and intervention dates) for the manuscript:

> **Veschio T, McKendrick K, Li L, Harrison K, Hunt LJ, Muench U, Smith CB, Aldridge M, Sean Morrison R, Rodin R. (2026). Opioid and Gabapentinoid Prescribing in Older Adults with Dementia Before and After the 2016 CDC Opioid Prescribing Guideline. *J Gen Intern Med*, 10.1007/s11606-026-10932-3. DOI: 10.1007/s11606-026-10932-3**

---

## Repository Contents

* **`01_data_prep_and_run_models.sas`**: 
  * Cleans and structures the raw cohort data into the analytic format.
  * Generates descriptive summary statistics of the cohort stratified by year.
  * Defines parameters (study years included and intervention dates) and invokes the analysis macro across **6 distinct model runs**.
* **`02_main_analysis_macro.sas`**: 
  * Contains the core SAS macro (`%[YourMacroName]`) that executes the primary interrupted time series analysis. Called directly by `01_data_prep_and_run_models.sas`.

---

## Software Requirements

* **Software:** SAS version 9.4 (SAS Institute Inc., Cary, NC)

---

## How to Reproduce the Analysis

1. **Data Access:** Due to data use agreement restrictions, the raw dataset is not included in this repository. Researchers can request access to the Medicare Current Beneficiary Dataset via the Centers for Medicare and Medicaid Services.
2. **Configure Paths:** Open `01_data_prep_and_run_models.sas` and update the directory macro variables at the top of the script:
   ```sas
   %let repo_dir = /path/to/this/repository;
   %let data_dir = /path/to/your/raw/data;
   ```
3. **Run the Pipeline:** Execute `01_data_prep_and_run_models.sas`. It will automatically load `02_main_analysis_macro.sas` via `%include`, output the yearly cohort summary tables, and run all 6 specified models sequentially.

---

## Citation & License

If you use or adapt this code, please cite the manuscript above and this software archive:
* **Code Archive DOI:** [Paste Zenodo DOI badge/link here after creating a GitHub Release]
* **License:** This code is licensed under the [MIT License](LICENSE).
