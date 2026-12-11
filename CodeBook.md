# CodeBook

## Dataset
Human Activity Recognition Using Smartphones Dataset
30 volunteers, 6 activities: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

## Variables in tidy_data.txt
- subject: ID of volunteer (1-30)
- activity: Name of activity (6 activities)
- Remaining 66 variables: Average of mean() and std() measurements
    - TimeBodyAccelerometerMeanX, etc.
    - Time = time domain, Frequency = frequency domain
    - Accelerometer / Gyroscope measurements
    - Mean = average, STD = standard deviation

## Transformations
1. Merged train and test sets
2. Extracted only mean and std columns
3. Replaced activity codes with activity names
4. Cleaned variable names (t -> Time, f -> Frequency, Acc -> Accelerometer, etc.)
5. Grouped by subject + activity and calculated mean for each variable
