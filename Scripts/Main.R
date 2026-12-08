# Main script for analysis of the accelerometer data -----------------------
# Original version of the code written by Oakleigh Wilson for collaboration with
# Moseby's research group in the Centre for Ecosystem Science, UNSW
# For more info, contact me at oakleigh.wilson05@gmail.com

# Set up ------------------------------------------------------------------
setwd("C:/Users/oaw001/OneDrive - University of the Sunshine Coast/MoesbyProject")
source("config_global.R")

species <- "rabbit" # define which of the species we are wokring on
source(paste0("config_", species, ".R")) # load in the specific configirations for this dataset

# Generating labelled data -------------------------------------------------
# Labelled data was generated using the scripts provided in the DevelopTrainingData folder
# all work was done by Brendan
# final annotations were provided to me in the following file
labelled_raw <- fread(file.path("Data", species, "Labelled", "Original_labelled_raw.csv"))

# Explore the data to determine the final behavioural categories
plotTraceExamples()
plotVolume()

# I relabelled the categories as follows...

# insert here....

fwrite(relabelled_raw, file.path("Data", species, "Labelled", "Cleaned_labelled_raw.csv"))

# Generating model ---------------------------------------------------------
features <- generate_features(relabelled_raw, sample_rate, overlap_percent, window_length)
tuning_metrics <- tune_model(features, 
                             k_folds = 4, inits = 3, rounds = 5, 
                             model = "RF", 
                             bounds = "default",
                             target_classes = target_class_list,
                             optimisation_macro, optimisation_metric)
parameters_all <- rbindlist(tuning_metrics$parameters)
parameters <- list(mtry = 2, num_trees = 500, max_depth = 15) # default option 

final_model <- generate_final_model(features, model = 'RF', parameters)

# Generate predictions -----------------------------------------------------
# When have the unlabelled data... do here...

