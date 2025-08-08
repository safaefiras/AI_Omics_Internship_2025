# Load the raw dataset from the raw_data folder
data <- read.csv("raw_data/patient_info.csv")

# View the data (optional, you can comment this out if running as a script)
# View(data)

# Check the structure of the dataset
str(data)

# Convert 'gender' to numeric: Female = 1, Male = 0
data$gender_num <- ifelse(data$gender == "Female", 1, 0)

# Convert 'smoker' to numeric: Yes = 1, No = 0
data$smoker_num <- ifelse(data$smoker == "Yes", 1, 0)

# Convert 'diagnosis' to a factor with levels "Normal" and "Cancer"
data$diagnosis <- factor(data$diagnosis, levels = c("Normal", "Cancer"))

# Save the cleaned dataset into the clean_data folder
write.csv(data, "clean_data/patient_info_clean.csv", row.names = FALSE)

# Optional: Print a message when done
cat("Data cleaning complete and saved to clean_data/patient_info_clean.csv\n")