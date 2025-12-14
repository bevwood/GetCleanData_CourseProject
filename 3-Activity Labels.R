#### Apply Descriptive Activity Names ####

   activity_labels <- read.table("activity_labels.txt", header = FALSE)
   colnames(activity_labels) <- c("Activity_Code", "Activity_Name")

   extracted_data <- merge(extracted_data, activity_labels, by = "Activity_Code", all.x = TRUE)

#### Reorder the columns so the Activity_Name appears before the Subject ID and features

   col_order <- c("Activity_Name", "Subject", setdiff(colnames(extracted_data), c("Activity_Name", "Subject", "Activity_Code")))
   extracted_data <- extracted_data[, col_order]

#### Remove the old numeric 'Activity_Code' column (it is no longer needed)
   extracted_data$Activity_Code <- NULL


#### Verification ####
   cat("Dimensions after merging activity names:", dim(extracted_data), "\n")
   cat("First 6 rows of the Activity_Name and Subject columns:\n")
   print(head(extracted_data[, 1:2]))