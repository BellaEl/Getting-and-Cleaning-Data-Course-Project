# The below script does the following:
# 1. Merges the training and the test sets to create one data set. 
# 2. Extracts only the measurements on the mean and standard deviation for each measurement. 
# 3. Uses descriptive activity names to name the activities in the data set. 
# 4. Appropriately labels the data set with descriptive variable names.
# 5. From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.

# Loading the libraries:
if (!require("dplyr")) install.packages("dplyr")
if (!require("stringr")) install.packages("stringr")
library(dplyr)
library(stringr)


# The folder named "UCI HAR Dataset" is created in the working directory only if it is not available yet:
if (!file.exists("UCI HAR Dataset")) {
  # Download and unzip if not found
  url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
  download.file(url, destfile = "wearables.zip", method = "curl")
  unzip("wearables.zip")
  file.remove("wearables.zip")
  message("Dataset downloaded and unzipped, zip file removed")
} else {
  message("Dataset already exists.")
}


# Read the files with metadata and give meaningful columns' names:
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")
colnames(activity_labels) <- c("activity_id", "activity_name")
features <- read.table("UCI HAR Dataset/features.txt")
colnames(features) <- c("feature_id", "feature_name")

# Read the train datasets:
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
X_train <- read.table("UCI HAR Dataset/train/X_train.txt")

# Read the test datasets:
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
X_test <- read.table("UCI HAR Dataset/test/X_test.txt")

# Merge train and test datasets
subject_full_set <- rbind(subject_train, subject_test) # contains subjects data
y_full_set <- rbind(y_train, y_test) # contains the activity
X_full_set <- rbind(X_train, X_test) # contains the features measurements

# According to the comments for each new file above, give meaningful column names:
colnames(subject_full_set) <- "subject"
colnames(y_full_set) <- "activity_id"
colnames(X_full_set) <- features$feature_name

# Combine the subject, the activity and the features into one dataset:
full_set <- cbind(subject_full_set, y_full_set, X_full_set)


# Sub-setting only features with mean or standard deviation measurements:
mean_std <- full_set %>%
  select(subject, activity_id,
         contains("mean()"),
         contains("std()"))

names(mean_std)

# Replace the activity_id with its name:
mean_std1 <- mean_std %>%
  left_join(activity_labels, by = "activity_id") %>%
  select(-activity_id) %>%
  relocate(activity_name, .after = subject)


# In the features names, more descriptive names could be given by removing "()" and substituting:

# - prefix f -> frequency;
# - prefix t -> time;
# - Acc -> Accelerometer;
# - Gyro -> Gyroscope;
# - Mag -> Magnitude

names(mean_std1) <- names(mean_std1) %>%
  str_replace_all("\\(\\)", "") %>%
  str_replace_all("^f", "frequency") %>%
  str_replace_all("^t", "time") %>%
  str_replace_all("Acc", "Accelerometer") %>%
  str_replace_all("Gyro", "Gyroscope") %>%
  str_replace_all("Mag", "Magnitude")


# Create a data frame comparing old and new column names to see if everything looks good:
column_name_changes <- data.frame(
  original_name = names(mean_std),
  new_name = names(mean_std1)
)
head(column_name_changes,20)


# Create independent tidy data set with the average of each variable for each activity and each subject: 
tidy_dataset <- mean_std1 %>%
  group_by(subject, activity_name) %>%
  summarise(across(everything(), mean), .groups = "drop")
# It now contains 180 observations - 30 participants * 6 activities and 68 features (mean value) for each combination.

# Write the output in text file: 
write.table(tidy_dataset, "tidy_dataset.txt", row.names = FALSE)

# Confirm completion
message("Tidy dataset successfully created and saved as 'tidy_dataset.txt'.")
