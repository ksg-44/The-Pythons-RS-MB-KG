# The-Pythons-RS-MB-KG
ConRR Team Activity

Relevant Files 
Pythons_Coding.R is the main coding script we have used. Please refer to this one. 

The Pythons Report.RMD is the main report. 

Please refer to this README.md for instructions of the analysis steps we conducted.

1. First we imported the data using read.xlsx 
2. We then inspected the dataset and ensuring harmonisation of the key variables. 
3. We decided to drop all the columns of the external data (A, B, South East)
that were not included in our team data. This included: "Smoker", "SES5"
4. we then harmonized all the colnames and the variables in the cols to be in the same
format in all the data frames
5. Then we merged the dataframes together
6. Then we ran the logistic regression and the summary stats to answer Q2
