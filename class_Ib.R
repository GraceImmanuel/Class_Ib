# --------------------------------------------------------------------------
#### Tasks ####

# 1. Set Working Directory
# Create a new folder on your computer "AI_Omics_Internship_2025".
setwd("C:/Users/YourName/Documents/Data_Analysis")

# 2. Create Project Folder
# In RStudio, create a new project named "Module_I" in your "AI_Omics_Internship_2025" folder.
setwd("C:/Users/Grace/Desktop/AI_Omics_Internship_2025/Module_I")

# Inside the project directory, create the following subfolders using R code:
# raw_data, clean_data, scripts, results or Tasks, plots etc
dir.create("raw_data")     # For storing raw data files
dir.create("clean_data")     # For storing cleaned data files
dir.create("scripts")   # For saving R scripts
dir.create("results")  # For saving analysis outputs or tasks
dir.create("plots")  # For saving plots

# ------------------------------------------------------------------
# 3. Download "patient_info.csv" dataset from GitHub repository

# load the dataset into your R environment
data <- read.csv(file.choose())

# View data in spreadsheet format
View(data)

# Inspect the structure of the dataset using appropriate R functions
# Check structure of the dataset
str(data)

# Identify variables with incorrect or inconsistent data types.

# Convert variables to appropriate data types where needed
data$gender <- as.factor(data$gender)
data$age <- as.numeric(data$age)
data$diagnosis <- as.factor(data$diagnosis)

str(data)

# Reorder factor levels manually
data$gender <- factor(data$gender, 
                      levels = c("Female", "Male"))
levels(data$gender)
data$diagnosis <- factor(data$diagnosis, 
                         levels = c("Cancer", "Normal"))
levels(data$diagnosis)
data$smoker <- factor(data$smoker, 
                      levels = c("Yes", "No"))
levels(data$smoker)

# Create a new variable for smoking status as a binary factor:

# 1 for "Yes", 0 for "No"
data$smoking_status <- factor(data$smoker,
                              levels = c("Yes", "No"),
                              labels = c(1,0))

# Save the cleaned dataset in your clean_data folder with the name patient_info_clean.csv

write.csv(data, file = "clean_data/patient_info_clean.csv")

# Save your R script in your script folder with name "class_Ib"
# Upload "class_Ib" R script into your GitHub repository