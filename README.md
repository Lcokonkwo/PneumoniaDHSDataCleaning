SPSS Data Cleaning and Vaccination Analysis Pipeline

Project Overview

* This repository contains SPSS syntax used to clean, transform, and analyze Demographic and Health Survey (DHS) data for vaccination outcomes.

The workflow generates standardized indicators for:
  * Immunization coverage
  * Vaccine dropout
  * Zero-dose prevalence
  * Vaccination completion
* The final dataset is structured for downstream analysis and dashboard development.

OBJECTIVES
* Standardize raw DHS variables into analytically usable formats
* Apply sampling weights for nationally representative estimates
* Compute key immunization indicators:
      * Pentavalent dropout
      * PCV dropout
      * Zero-dose status
      * Vaccination Completion Index (VCI)
* Restrict analysis to children aged 12–23 months in line with global reporting standards

Data Processing Workflow

1. VARIABLES SELECTION
    * Retains only relevant variables from the DHS dataset

2. VACCINE RECODING

* Converts original DHS vaccination variables into binary indicators:
      * 0 → Not received
      * 1 → Received (from original codes 1–3)
      * Missing values handled as system missing
  
* New variables created:
      * BCG
      * Penta1, Penta3
      * PCV1, PCV2, PCV3
      * Measles

3. WEIGHTING

  * Applies DHS sampling weights to ensure representativeness
  * Weight variable:

  * v005
* Transformation:

  * Weight = v005 / 1,000,000

4. DROPOUT INDICATORS

* PCV Dropout:
    * 1 → Received PCV1 but not PCV3
    * 0 → Completed PCV series
* Pentavalent Dropout:
    * 1 → Received Penta1 but not Penta3
    * 0 → Completed pentavalent series

5. POPULATION FILTERING

* Restricts dataset to:
    * Children aged 12–23 months (b19)
* Ensures comparability with WHO and UNICEF indicators

6. VACCINATION COMPLETION INDEX (VCI)

* Binary classification:
    * 1 → Fully vaccinated (BCG, Penta3, PCV3, Measles)
    * 0 → Not fully vaccinated

7. ZERO-DOSE CLASSIFICATION

* Identifies children who received no vaccines:
    * No BCG
    * No Pentavalent (any dose)
    * No PCV (any dose)
    * No Measles

8. SOCIO-DEMOGRAPHIC RECODING 

* Recodes selected variables for analysis
* Example:
  * Birth order (bord) grouped into:

    * First
    * Second
    * Third
    * Fourth
    * Fifth or higher

Output and Use Cases

* Dashboard development (Power BI, Tableau)
* Immunization equity analysis (wealth, region, residence)
* Program monitoring and evaluation
* Policy and decision-making support

Analytical Assumptions

* Vaccination status treated as binary (received vs not received)
* Missing values excluded from analysis
* Dropout calculated only among children who initiated vaccination
* Age restriction ensures alignment with global standards

How to Use

* Open the syntax file in IBM SPSS Statistics
* Update file paths to match your local environment
* Run the syntax sequentially
* Export the cleaned dataset (.sav) for analysis or visualization

Limitations

* Relies on survey data with potential recall bias
* Limited handling of missing data
* No inclusion of card verification logic
* Analysis is descriptive; no advanced statistical modeling included

Future Improvements

* Add multilevel and regression analysis
* Extend dropout analysis to include timing and delays
* Transition workflow to reproducible environments such as R or Python
