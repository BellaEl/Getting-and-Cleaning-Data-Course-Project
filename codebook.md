
# **Data**
- Source: *https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip*;
- Full description from the authors: *http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones* and also in the *README.txt* in the original data;
- the data is described as having no missing values and this is taken into consideration for the project;
- according to the assignment task, only part of the original dataset is used in this course project, namely:
    - metadata from *activity_labels.txt* & *features.txt*
    - observations from *train* and *test* sub-folders, containing information for the subjects (30 in total), the activity they performed (6 in total) and different features (variables) that were measured during these activities (561 in total).

# **Information on Variables**
- The experiments have been carried out with a group of 30 volunteers, who performed 6 activities (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING) wearing a smartphone (Samsung Galaxy S II) on the waist. 
- The features in this database come from the accelerometer and gyroscope 3-axial raw signals tAcc-XYZ and tGyro-XYZ.
- From the raw data, additional features were derived: Jerk signals (tBodyAccJerk-XYZ and tBodyGyroJerk-XYZ), magnitude of these three-dimensional signals (tBodyAccMag, tGravityAccMag, tBodyAccJerkMag, tBodyGyroMag, tBodyGyroJerkMag) and additionally some of the signals were further transformed using Fast Fourier Transform to produce other features (fBodyAcc-XYZ, fBodyAccJerk-XYZ, fBodyGyro-XYZ, fBodyAccJerkMag, fBodyGyroMag, fBodyGyroJerkMag).
- These signals were used to estimate variables of the feature vector for each pattern ('-XYZ' is used to denote 3-axial signals in the X, Y and Z directions):
  - tBodyAcc-XYZ  
  - tGravityAcc-XYZ  
  - tBodyAccJerk-XYZ  
  - tBodyGyro-XYZ  
  - tBodyGyroJerk-XYZ  
  - tBodyAccMag  
  - tGravityAccMag  
  - tBodyAccJerkMag  
  - tBodyGyroMag  
  - tBodyGyroJerkMag  
  - fBodyAcc-XYZ  
  - fBodyAccJerk-XYZ  
  - fBodyGyro-XYZ  
  - fBodyAccMag  
  - fBodyAccJerkMag  
  - fBodyGyroMag  
  - fBodyGyroJerkMag
- Additional vectors were obtained by averaging the signals in a signal window sample and were used on the angle() variable:
  - gravityMean
  - tBodyAccMean
  - tBodyAccJerkMean
  - tBodyGyroMean
  -tBodyGyroJerkMean

- Additional clarifications:
  - prefix 't': time
  - prefix 'f': frequency
  - mean(): Mean value
  - std(): Standard deviation
  - mad(): Median absolute deviation 
  - max(): Largest value in array
  - min(): Smallest value in array
  - sma(): Signal magnitude area
  - energy(): Energy measure. Sum of the squares divided by the number of values
  - iqr(): Interquartile range
  - entropy(): Signal entropy
  - arCoeff(): Autorregresion coefficients with Burg order equal to 4
  - correlation(): correlation coefficient between two signals
  - meanFreq(): Weighted average of the frequency components to obtain a mean frequency
  - angle(): Angle between vectors


# **Transformations of the data**
Transformations are performed in 5 steps, according to the assignment task:


**1. Merges the training and the test sets to create one data set.**
It included:

- data read;
- explore the files in the dataset;
- give meaningful names of the two tables with the metadata (*activity_labels.txt* & *features.txt*);
- merge back the train and the test datasets using *rbind()*;
- merge the three parts of the data - subjects, activities and the features in one full set, using *cbind()*


**2. Extracts only the measurements on the mean and standard deviation for each measurement.**
It included:

- sub-setting the columns of the full set by chained dplyr data transformation using the pipe operator (%>%);
- keeping in a new data set **mean_std** only the following columns: 
    - *subject*; 
    - *activity_id*;
    - all features which have *mean()* or *std()* in their names (with the use of *contains()* function). **Note: some other features contain *Mean* in their names, but they a not just measurements on the mean as required in the task, but weighted average (meanFreq()) or Angle between vectors, so those are not included.**

**3. Uses descriptive activity names to name the activities in the data set.**
It included:

- use of chained dplyr data transformation for joining the **mean_std** and the **activity_labels** by *activity_id* and replacing *activity_id* column with *activity_name*.


**4. Appropriately labels the data set with descriptive variable names.**
It included:

- explore the features names to identify which names shall be more descriptive;
- replace the acronyms with full names;
- remove *()* from the names;
- renaming of the features with the use of chained data transformation using *str_replace_all()* function;
- store the output in new dataset **mean_std1**;
- view of the old and the new feature names in a table view to confirm that everything looks good.

**5. From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.**
It included:

- perform chained data transformation to create new **tidy_dataset**, by 
    - grouping the data by *subject* and *activity_name*; 
    - summarising all features by their mean value;
    - dropping the groups afterwards;
- create the final **tidy_dataset.txt** by using *write.table()* function.