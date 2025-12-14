#### Independent tidy data set (Summary) ####

library(dplyr)

   tidy_summary <- extracted_data %>%
      group_by(Activity_Name, Subject) %>%
      summarise(across(everything(), mean), .groups = 'drop')

#### Rename columns to indicate they are now averages ####

   colnames(tidy_summary)[3:ncol(tidy_summary)] <- paste0("Average_", colnames(tidy_summary)[3:ncol(tidy_summary)])


#### Verification ####
   cat("Dimensions of the final tidy summary data set (Groups x Features):", dim(tidy_summary), "\n")
   cat("First 6 rows of the final tidy summary:\n")

   print(head(tidy_summary[, 1:5]))

#### Write the final tidy data set to a file

write.table(tidy_summary, "Tidy_Data_Set_Final.txt", row.name = FALSE)