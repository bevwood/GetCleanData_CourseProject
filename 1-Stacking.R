#### Read and Combine Files ####

   subject_test <- read.table("subject_test.txt", header = FALSE)
   subject_train <- read.table("subject_train.txt", header = FALSE)
   subject_combined <- rbind(subject_test, subject_train)
   
   y_test <- read.table("y_test.txt", header = FALSE)
   y_train <- read.table("y_train.txt", header = FALSE)
   y_combined <- rbind(y_test, y_train)
   
   X_test <- read.table("X_test.txt", header = FALSE, sep = "")
   X_train <- read.table("X_train.txt", header = FALSE, sep = "")
   X_combined <- rbind(X_test, X_train)
   
#### Confirm File Dimensions ####
   
   cat("subject_combined dimensions (rows, columns):", dim(subject_combined),"\n")
   
   cat("y_combined dimensions (rows, columns):", dim(y_combined), "\n")
   
   cat("X_combined dimensions (rows, columns):", dim(X_combined), "\n")

   