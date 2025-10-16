## Final project: Getting and Cleaning Data Course 

### Reposirory contents
This repository contains 4 files, prepared according to the assignment requirements and ready for peers'review:

- **run_analysis.R**
- **readme.md**
- **codebook.md**
- **tidy_dataset.txt**

### Data
The dataset used is the [Human Activity Recognition Using Smartphones Dataset](https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip). When unzipped, it creates a folder named **UCI HAR Dataset**. According to the assignment requirements, the R script shall be able to run as long as the data is in the working directory. 

To manage this efficiently, the script:

- Downloads and extracts the dataset into **UCI HAR Dataset**, only if it is not already present;
- Removes the *.zip* file after extraction to keep the workspace tidy.

The data was downloaded on 2025-10-16.
The dataset variables and the transformation of the data are described in the codebook.md.

### Script
Most of the script uses functions from the base R, but some code requires the following libraries which are loaded at the beginning of the script:

- *library(**dplyr**)* - for data manipulation (*select, group_by, summarise,* etc.)
- *library(**stringr**)* - for string manipulation (*str_replace_all*)

Before loading the *dplyr* and *stringr* packages, the script checks for their availability and installs them from CRAN if necessary.

### Output
The output file (tidy dataset according to the assignment task) is stored as **tidy_dataset.txt** in the current working directory. It contains the average of each variable for each activity and each subject, as required by the assignment.