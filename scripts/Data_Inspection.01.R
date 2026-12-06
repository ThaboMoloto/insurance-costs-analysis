 
# In this project we provide an analysis of medical insurance costs and 
# the factors associated with variation in those costs.

# This is a entry level data analysis project that aims to show the basic skills 
# I was taught in first year, and other skills that are self-taught.


# We have a data-set that contains 1338 observations of 7 variables, namely:
# Age, Sex, BMI (Body Mass Index), Children, Smoker, Region, and the medical 
# costs charged for 1338 arbitrary clients.




#Imported data:

data <- read.csv("C:/Users/thabo/Desktop/insurance.csv", header = TRUE) 


#For most of this project, we will focus on Insurance costs charged.


###          Phase 1: Data Acquisition and cleaning:        ###


head(data$charges) # First 6 Insurance costs.

tail(data$charges) # Last 6 Insurance costs.

dim(data) # Number of rows and colomns respectfully.

names(data) # Variables of interest for each person.

str(data) # Structure and data types, namely:  Character, Numeric and Integer.



## Check quality of data (Errors, duplicates)


colSums(is.na(data)) #No missing values.

sum(duplicated(data)) # 1 duplicate:

# Which duplicate?

which(duplicated(data)) # 582th observation is a duplicate, let's delete it.

data[duplicated(data) | duplicated(data, fromLast = TRUE), ] # Display of 
# original and it's duplicate.

# It is extremely improbable for two people to have so many identical variables.
# However, it is not impossible. Due to the low probability, we assume it is the 
# same person,thus, we will delete 582th observation.

data_clean <- data[!duplicated(data), ]


# We now have 1337 non-duplicated observations.



## Empiracal Statistics:

# To simplify code I will store the charged amount as follows:

x <- data_clean$charges

# Average Insurance Premium Amount:

mean(x)

# Median Charge:

median(x)

var(x) # Variance.

sd(x)  # Standard Deviation.


##   Phase 1 Complete.





