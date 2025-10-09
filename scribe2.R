



# SECTION 1: BASIC CALCULATOR OPERATIONS AND VARIABLES ---

 Basic Arithmetic (often run directly in the console)
5 + 7
abs(-17)

 #Variable Assignment
X <- -12
X + 7
abs(X)

 #Vector Assignment (ordered n-tuple)
The 'c()' function is used to combine values into a vector.
y <- c(-12, 6, 0, -1)

# Operations on vectors are performed component-wise
2 * y
abs(y)


# --- SECTION 2:  DATA IMPORT --

# Installation (ONLY execute this once per machine)
# install.packages("readxl") 

# Load the package. This must be run every time you start a new session.
# readxl provides functionality for working with Excel spreadsheets.
Library(readxl) 

# Load the Tidyverse ecosystem (contains ggplot2, dplyr, etc.)
Library(tidyverse) 




# SECTION 3: DATA SUMMARIES AND HANDLING MISSING DATA 


# Calculate the mean runtime (syntax: dataset$variable)
# mean(Scooby$runtime) 


# Calculate the mean IMDb rating by removing missing values (na.rm = TRUE)
# mean(Scooby$IMDb, na.rm = TRUE) 


# SECTION 4: EXPLORING BUILT-IN DATA (MPG) 

R
install.packages("tidyverse"
library(tidyverse)
data() 

View(mpg) 

?mpg
?mean

# Glimpse provides a top-level overview of variable names and types
Glimpse(mpg) 


# SECTION 5: DATA WRANGLING (FILTERING AND MUTATING)

# 
MPG_efficient <- filter(mpg, cty >= 20)


# Filter 2: Keep only rows where the manufacturer is exactly "Ford"

MPG_ford <- filter(mpg, manufacturer == "Ford")


MPG_metric <- mutate(mpg, cty_metric = 0.425143706 * cty)
# Glimpse(MPG_metric)
PG_metric_piped <- mpg %>% 
  mutate(cty_metric = 0.425143706 * cty)


#  SECTION 6: GROUPED SUMMARIES (GROUP_BY AND SUMMARIZE) 

# Group the data by 'class', then summarize to find the mean and median cty for each group
mpg %>%
  group_by(class) %>% 
  # 'summarize' or 'summarise' both work
  summarize(
    mean_cty = mean(cty), 
    median_cty = median(cty)
  )


# SECTION 7: DATA VISUALIZATION (GGPLOT2 - GRAMMAR OF GRAPHICS) 

# The core command specifies data and aesthetics (aes)

# 1. Histogram: Map 'cty' to the x-axis, then add the histogram geometry
ggplot(mpg, aes(x = cty)) + 
  geom_histogram()

# 1a. Change non-data aspects (labels)
ggplot(mpg, aes(x = cty)) + 
  geom_histogram() +
  labs(x = "City mileage")

# 1b. Frequency Polygon (changing only the geometry layer)
ggplot(mpg, aes(x = cty)) + 
  geom_freqpoly()

# 1c. Layering geometries (histogram and frequency polygon combined)
ggplot(mpg, aes(x = cty)) + 
  geom_histogram() +
  geom_freqpoly()

# 2. Scatter Plot: Map 'cty' to x and 'hwy' to y, then add the point geometry
ggplot(mpg, aes(x = cty, y = hwy)) +
  geom_point()

# 2a. Adding a smoother/regression line
# method = "lm" specifies a linear model.
ggplot(mpg, aes(x = cty, y = hwy)) +
  geom_point() +
  geom_smooth(method = "lm") 

# 2b. Adding a color aesthetic based on the 'class' variable
ggplot(mpg, aes(x = cty, y = hwy, color = class)) +
  geom_point()
  
# 2c. Changing the color palette (using the colorblind-friendly "Dark2" palette)
ggplot(mpg, aes(x = cty, y = hwy, color = class)) +
  geom_point() +
  scale_color_brewer(palette = "Dark2")


