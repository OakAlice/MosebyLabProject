# Main script for analysis of the accelerometer data -----------------------
# Original version of the code written by Oakleigh Wilson for collaboration with
# Moseby's research group in the Centre for Ecosystem Science, UNSW
# For more info, contact me at oakleigh.wilson05@gmail.com

# In general, this is a very hands-on script
# Sourceable files will be denoted as such, otherwise assume manual work-through
# This is base code and will need to be tweaked and updated to the specifics of each dataset

# Set up ------------------------------------------------------------------
setwd("C:/Users/oaw001/OneDrive - University of the Sunshine Coast/MoesbyProject")

pacman::p_load(tidyverse,
               data.table,
               plotly,
               purrr)

# Step 1: Generating training data ------------------------------------------
# This stage is mainly manual and can be done with the following scripts
# (Though I think you guys used your own script? In which case, ignore this)
rstudioapi::navigateToFile(file = file.path("Scripts", "DevelopTrainingData", "Main_Alignment.R"))

# Explore the data to determine the final behavioural categories
# This is fully manual and iterative and can be controlled here:
rstudioapi::navigateToFile(file = file.path("Scripts", "DevelopTrainingData", "Main_Explore.R"))

# Step 2: Generating features from the data ---------------------------------
# This stage is automated and can just be run
# However, recommend working through with a tiny amoutn of data first to debug on system
# also need to set the run variables first
desired_window = 1 # in seconds
sample_rate = 25 # sampling frequency
desired_overlap = 0 # how much does each window overlap
available_axes <- c("x", "y", "z") # the name of your axes
source(file.path("Scripts", "DevelopingTrainingData", "GenerateFeatures_Functions.R"))
source(file.path("Scripts", "DevelopingTrainingData", "Main_GenerateFeatures.R"))