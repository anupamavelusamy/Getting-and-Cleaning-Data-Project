# Getting and Cleaning Data - Course Project
# run_analysis.R

# 1. Merge training and test sets

# Read train data
X_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

# Read test data
X_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

# Read features and activity labels
features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

# Merge train and test
X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

# 2. Extract only mean and std measurements
mean_std <- grep("-(mean|std)\\(\\)", features[,2])
X <- X[, mean_std]
names(X) <- features[mean_std, 2]

# 3. Use descriptive activity names
y[,1] <- activity_labels[y[,1], 2]
names(y) <- "activity"

# 4. Label dataset with descriptive variable names
names(subject) <- "subject"
cleaned_data <- cbind(subject, y, X)

# Clean variable names
names(cleaned_data) <- gsub("^t", "Time", names(cleaned_data))
names(cleaned_data) <- gsub("^f", "Frequency", names(cleaned_data))
names(cleaned_data) <- gsub("Acc", "Accelerometer", names(cleaned_data))
names(cleaned_data) <- gsub("Gyro", "Gyroscope", names(cleaned_data))
names(cleaned_data) <- gsub("Mag", "Magnitude", names(cleaned_data))
names(cleaned_data) <- gsub("BodyBody", "Body", names(cleaned_data))
names(cleaned_data) <- gsub("-mean\\(\\)", "Mean", names(cleaned_data))
names(cleaned_data) <- gsub("-std\\(\\)", "STD", names(cleaned_data))
names(cleaned_data) <- gsub("-", "", names(cleaned_data))

# 5. Create tidy dataset with average of each variable for each activity and subject
library(dplyr)
tidy_data <- cleaned_data %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# Save tidy dataset
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

print("Done! tidy_data.txt created")
