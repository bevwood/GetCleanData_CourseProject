# GetCleanData_CourseProject
The purpose of this project is to demonstrate my ability to collect, work with, and clean a data set. The goal is to prepare tidy data that can be used for later analysis. 

1-Stacking.R is the script that row binds the paired test and train files for the subjects, activities and feature data. 
  There are now three combined files instead of six that need to be merged. File dimensions are a check on the success of this binding; in particular, the same number of rows (10,299) and
  columns as expected (just 1 for subject and activity and 561 for data).

2-MergeNameExtract.R is the script that column binds the three combined files to create one data file. 
  The header row is created with the direct entry of "Subject" and "Activity_Code" as well as the features list for the reamaining 561 columns. 
  The extracted_data file is an extract that contains only the "Subject", "Activity_Code" and the 66 columns that include "mean" or "std".
  File dimensions are a check on the success of this binding; in particular, the same number of rows (10,299) and 68 columns.

3-ActivityLabel.R is the script that replaces the "Activity_Code" with "Activity_Name" which then needs columns reordered to have the tidy data needed to summarize for the final step of 
  this project. 

4-TidySummary.R is the script that averages all measures by activity and subject. This reduces the table to be 180 rows across 68 columns.
