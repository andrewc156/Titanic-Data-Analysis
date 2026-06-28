# Load packages
library(ggplot2)

# Load the dataset
ds <- read.csv("titanic_data.csv")

# Q1: count the passengers
nrow(ds)

# Q2: view variables and summary
str(ds)
summary(ds)

# Q3: survival frequency and proportion tables
survived_freq <- table(ds$Survived)
survived_freq

survived_prop <- prop.table(survived_freq)
round(survived_prop, 3)

survived_table <- cbind(Frequency  = survived_freq,
                        Proportion = round(survived_prop, 3))
survived_table

survived_df <- as.data.frame(survived_freq)
colnames(survived_df) <- c("Survived", "Frequency")
survived_df$Proportion <- survived_df$Frequency / sum(survived_df$Frequency)

# Make survival bar chart
ggplot(survived_df, aes(x = Survived, y = Frequency, fill = Survived)) +
  geom_col() +
  geom_text(aes(label = Frequency), vjust = -0.3) +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Survival Counts", x = "Survived", y = "Number of Passengers") +
  theme_minimal() + theme(legend.position = "none")

# Make survival proportion chart
ggplot(survived_df, aes(x = Survived, y = Proportion, fill = Survived)) +
  geom_col() +
  geom_text(aes(label = paste0(round(100 * Proportion, 1), "%")), vjust = -0.3) +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Survival Proportions", x = "Survived", y = "Proportion") +
  theme_minimal() + theme(legend.position = "none")

# Q4: passenger class frequency and proportion tables
class_freq <- table(ds$Class)
class_freq

class_prop <- prop.table(class_freq)
round(class_prop, 3)

class_table <- cbind(Frequency  = class_freq,
                     Proportion = round(class_prop, 3))
class_table

class_df <- as.data.frame(class_freq)
colnames(class_df) <- c("Class", "Frequency")
class_df$Proportion <- class_df$Frequency / sum(class_df$Frequency)

# Make class bar chart
ggplot(class_df, aes(x = Class, y = Frequency, fill = Class)) +
  geom_col() +
  geom_text(aes(label = Frequency), vjust = -0.3) +
  labs(title = "Passenger Class Counts", x = "Class", y = "Number of Passengers") +
  theme_minimal() + theme(legend.position = "none")

# Make class proportion chart
ggplot(class_df, aes(x = Class, y = Proportion, fill = Class)) +
  geom_col() +
  geom_text(aes(label = paste0(round(100 * Proportion, 1), "%")), vjust = -0.3) +
  labs(title = "Passenger Class Proportions", x = "Class", y = "Proportion") +
  theme_minimal() + theme(legend.position = "none")

# Q5: men, women, and children frequency and proportion tables
mwc_freq <- table(ds$MWC)
mwc_freq

mwc_prop <- prop.table(mwc_freq)
round(mwc_prop, 3)

mwc_table <- cbind(Frequency  = mwc_freq,
                   Proportion = round(mwc_prop, 3))
mwc_table

mwc_df <- as.data.frame(mwc_freq)
colnames(mwc_df) <- c("MWC", "Frequency")
mwc_df$Proportion <- mwc_df$Frequency / sum(mwc_df$Frequency)

# Make MWC bar chart
ggplot(mwc_df, aes(x = MWC, y = Frequency, fill = MWC)) +
  geom_col() +
  geom_text(aes(label = Frequency), vjust = -0.3) +
  labs(title = "MWC Counts", x = "MWC", y = "Number of Passengers") +
  theme_minimal() + theme(legend.position = "none")

# Make MWC proportion chart
ggplot(mwc_df, aes(x = MWC, y = Proportion, fill = MWC)) +
  geom_col() +
  geom_text(aes(label = paste0(round(100 * Proportion, 1), "%")), vjust = -0.3) +
  labs(title = "MWC Proportions", x = "MWC", y = "Proportion") +
  theme_minimal() + theme(legend.position = "none")

# Q6: class department frequency table
classdept_freq <- table(ds$Class_Dept)
names(classdept_freq)[names(classdept_freq) == ""] <- "(Not specified)"
classdept_freq

classdept_df <- as.data.frame(classdept_freq)
colnames(classdept_df) <- c("Department", "Frequency")
classdept_df$Percentage <- 100 * classdept_df$Frequency / sum(classdept_df$Frequency)

# Make class department counts bar chart
ggplot(classdept_df, aes(x = reorder(Department, Frequency), y = Frequency,
                         fill = Department)) +
  geom_col() +
  coord_flip() +
  labs(title = "Class Department Counts", x = "Class Department",
       y = "Number of People") +
  theme_minimal() + theme(legend.position = "none")

# Make class department percentages bar chart
ggplot(classdept_df, aes(x = reorder(Department, Percentage), y = Percentage,
                         fill = Department)) +
  geom_col() +
  coord_flip() +
  labs(title = "Class Department Percentages", x = "Class Department",
       y = "Percentage of People") +
  theme_minimal() + theme(legend.position = "none")

# Count the H&W Guarantee Group members
hw_guarantee <- sum(grepl("H&W Guarantee Group", ds$Class_Dept))
hw_guarantee

# Count the musicians
musicians <- sum(grepl("Musician", ds$Class_Dept))
musicians

# Q7: age descriptive statistics
summary(ds$Age)
sd(ds$Age, na.rm = TRUE)
sum(is.na(ds$Age))

# Make age histogram
ggplot(ds, aes(x = Age)) +
  geom_histogram(bins = 20, fill = "steelblue", color = "white") +
  labs(title = "Distribution of Age", x = "Age (years)", y = "Count") +
  theme_minimal()

# Make age boxplot
ggplot(ds, aes(y = Age)) +
  geom_boxplot(fill = "steelblue") +
  labs(title = "Boxplot of Age", y = "Age (years)") +
  theme_minimal() + theme(axis.text.x = element_blank())

# Q8: ticket price descriptive statistics
summary(ds$Paid)
sd(ds$Paid, na.rm = TRUE)
sum(is.na(ds$Paid))

# Make ticket price histogram
ggplot(ds, aes(x = Paid)) +
  geom_histogram(bins = 30, fill = "darkgreen", color = "white") +
  labs(title = "Distribution of Ticket Prices", x = "Fare Paid", y = "Count") +
  theme_minimal()

# Make ticket price boxplot
ggplot(ds, aes(y = Paid)) +
  geom_boxplot(fill = "darkgreen") +
  labs(title = "Boxplot of Ticket Prices", y = "Fare Paid") +
  theme_minimal() + theme(axis.text.x = element_blank())

# Q9: class vs survival contingency table
class_surv <- table(ds$Class, ds$Survived)
class_surv

round(prop.table(class_surv, 1), 3)

# Make class vs survival 100% stacked bar chart
ggplot(ds, aes(x = Class, fill = Survived)) +
  geom_bar(position = "fill") +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Survival by Class (100% Stacked)", x = "Class",
       y = "Proportion", fill = "Survived") +
  theme_minimal()

# Q10: MWC vs survival contingency table
mwc_surv <- table(ds$MWC, ds$Survived)
mwc_surv

round(prop.table(mwc_surv, 1), 3)

# Make MWC vs survival 100% stacked bar chart
ggplot(ds, aes(x = MWC, fill = Survived)) +
  geom_bar(position = "fill") +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Survival by MWC (100% Stacked)", x = "MWC",
       y = "Proportion", fill = "Survived") +
  theme_minimal()

# Q11: age by survival status
aggregate(Age ~ Survived, data = ds,
          FUN = function(x) round(summary(x), 2))

tapply(ds$Age, ds$Survived,
       function(x) round(sd(x, na.rm = TRUE), 2))

# Make age by survival boxplot
ggplot(ds, aes(x = Survived, y = Age, fill = Survived)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Age by Survival Status", x = "Survived", y = "Age (years)") +
  theme_minimal() + theme(legend.position = "none")

# Make age by survival histograms
ggplot(ds, aes(x = Age, fill = Survived)) +
  geom_histogram(bins = 20, color = "white") +
  facet_wrap(~ Survived) +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Age by Survival Status", x = "Age (years)", y = "Count") +
  theme_minimal() + theme(legend.position = "none")

# Q12: ticket price by survival status
aggregate(Paid ~ Survived, data = ds,
          FUN = function(x) round(summary(x), 2))

tapply(ds$Paid, ds$Survived,
       function(x) round(sd(x, na.rm = TRUE), 2))

# Make ticket price by survival boxplot
ggplot(ds, aes(x = Survived, y = Paid, fill = Survived)) +
  geom_boxplot() +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Ticket Price by Survival Status", x = "Survived", y = "Fare Paid") +
  theme_minimal() + theme(legend.position = "none")

# Make ticket price by survival histograms
ggplot(ds, aes(x = Paid, fill = Survived)) +
  geom_histogram(bins = 30, color = "white") +
  facet_wrap(~ Survived) +
  scale_fill_manual(values = c("Died" = "tomato", "Survived" = "seagreen")) +
  labs(title = "Ticket Price by Survival Status", x = "Fare Paid", y = "Count") +
  theme_minimal() + theme(legend.position = "none")

# Q13: correlation between age and ticket price
cor(ds$Age, ds$Paid, use = "complete.obs")

# Make age vs ticket price scatterplot
ggplot(ds, aes(x = Age, y = Paid)) +
  geom_point(alpha = 0.3, color = "blue") +
  geom_smooth(method = "lm", color = "red", se = FALSE) +
  labs(title = "Age vs. Ticket Price", x = "Age (years)", y = "Fare Paid") +
  theme_minimal()

# Q14: create new passenger class variable
ds$PassengerClass <- ifelse(ds$Class == "1", "First Class",
                            ifelse(ds$Class == "2", "Second Class",
                                   ifelse(ds$Class == "3", "Third Class", "Crew")))

ds$PassengerClass <- factor(ds$PassengerClass,
                            levels = c("First Class", "Second Class", "Third Class", "Crew"))

newclass_freq <- table(ds$PassengerClass)
newclass_freq

round(prop.table(newclass_freq), 3)

# Q15: create new age category variable
ds$AgeCategory <- cut(ds$Age,
                      breaks = c(-Inf, 3, 12, 17, 24, 34, 54, Inf),
                      labels = c("Baby", "Child", "Teenager", "Young Adult",
                                 "Middle Adult", "Older Adult", "Senior"),
                      right  = TRUE)

table(ds$AgeCategory)

agecat_surv <- table(ds$AgeCategory, ds$Survived)
agecat_surv

round(prop.table(agecat_surv, 1), 3)

# Export the dataset with the new variables
write.csv(ds, "titanic_data_modified.csv", row.names = FALSE)