#### Final Merge (Column Bind) ####

   final_data <- cbind(subject_combined, y_combined, X_combined) 
   cat("Dimensions of the final merged dataset (Total Rows, Total Columns):", dim(final_data), "\n")

   print("First 6 rows and first 5 columns of the final_data:")
   head(final_data[, 1:5])
   
#### Read the Feature Names (Column Labels) ####
   
   features <- read.table("features.txt", header = FALSE)
   feature_names <- features[, 2] 
   
#### Assign Column Names ####
   column_names <- c("Subject", "Activity_Code", feature_names)
   colnames(final_data) <- column_names 
   cat("First 5 *Descriptive* Column Names:\n")
   
   print(head(colnames(final_data), 5))
   
  
#### Identify and Extract Mean and SD Columns ####
   columns_to_keep <- grep("Subject|Activity_Code|mean\\(\\)|std\\(\\)", column_names, ignore.case = TRUE)
   extracted_data <- final_data[, columns_to_keep]
   
   cat("Dimensions of extracted_data:", dim(extracted_data), "\n")
   cat("First 5 extracted column names:\n")
   
   print(head(colnames(extracted_data), 5))