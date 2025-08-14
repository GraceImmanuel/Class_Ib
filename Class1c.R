# Practice Exercises 

# ----------------------------------------------------------------------------------------------------------------

# 1. Check Cholesterol level (using if) 
# Write an If statement to check cholesterol level is greater than 240, 
# if true, it will prints “High Cholesterol”

cholesterol <- 230
if (cholesterol > 240) {
  print("High Cholesterol")
}

# ----------------------------------------------------------------------------------------------------------------

# 2. Blood Pressure Status (using if...else)
# Write an if…else statement to check if blood pressure is normal.
# If it’s less than 120, print: “Blood Pressure is normal”
# If false then print: “Blood Pressure is high”

Systolic_bp <- 130
if (Systolic_bp < 120) {
  print("Blood Pressure is normal")
} else {
  print("Blood Pressure is high")
}
# ----------------------------------------------------------------------------------------------------------------

# 3. Automating Data Type Conversion with for loop

# Use patient_info.csv data and its metadata.
data <- read.csv(file.choose())
patient_info <- read.csv(file.choose())
# Perform the following steps separately on each dataset (data and metadata).
# Create a copy of the dataset to work on.
metadata <- data
patient_info2 <- patient_info

# Identify all columns that should be converted to factor type.
str(patient_info2) #patient_info2$gender, patient_info2$diagnosis, patient_info2$smoker
str(metadata) #metadata$height, metadata$gender

# Store their names in a variable (factor_cols).
factor_cols <- c("gender", "height", "diagnosis", "smoker")
# Example: factor_cols <- c("gender", "smoking_status")

# *******Use a for loop to convert all the columns in factor_cols to factor type.

for (col in factor_cols) {
  metadata[[col]] <- as.factor(metadata[[col]])
} 
for (col in factor_cols) {
  patient_info2[[col]] <- as.factor(patient_info2[[col]])
} 

# Pass factor_cols to the loop as a vector.

# Hint:
# for (col in factor_cols) {
#   data[[col]] <- as.factor(data[[col]])  # Replace 'data' with the name of your dataset
# }

# ----------------------------------------------------------------------------------------------------------------

# 4. Converting Factors to Numeric Codes

#FOR PATIENT DATA COPY
# Choose one or more factor columns (e.g., smoking_status). 
binary_cols <- c("diagnosis","smoker", "gender") 
# Convert "Yes" to 1 and "No" to 0 using a for loop.
for (col in binary_cols) {
  if (col == "smoker") {
    patient_info2 [[col]] <- ifelse (patient_info2 [[col]] == "Yes", 1,0)
  } else if (col == "diagnosis") {
    patient_info2 [[col]] <- ifelse (patient_info2 [[col]] == "Cancer", 1,0)
  } else if (col == "gender") {
    patient_info2 [[col]] <- ifelse (patient_info2 [[col]] == "Male", 1,0)
  }
}

#FOR METADATA COPY
# Choose one or more factor columns (e.g., smoking_status). 
binary_cols2 <- c("height", "gender") 
#Define height Mapping
height_map <- c("Short" = 0, "Medium" = 1, "Tall" = 2)
# Convert "Yes" to 1 and "No" to 0 using a for loop.
for (col in binary_cols2) {
  if (col == "height") {
    metadata [[col]] <- as.integer(height_map[metadata [[col]]])
  } else if (col == "gender") {
    metadata [[col]] <- ifelse (metadata [[col]] == "Male", 1,0)
  }
}

# Hint:
# binary_cols <- c("smoking_status")   # store column names in a vector
# use ifelse() condition inside the loop to replace Yes with 1 and No with 0
# for (col in binary_cols) {
#   data[[col]] <- # insert your ifelse() code here
# }

# ---------------------------------------------------------------------------------------------------------------

# 5. Verification:
#    Compare the original and modified datasets to confirm changes.
str(data)
str(metadata)
str(patient_info)
str(patient_info2)