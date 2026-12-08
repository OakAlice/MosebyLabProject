# Main script for analysis of the accelerometer data -----------------------
# Original version of the code written by Oakleigh Wilson for collaboration with
# Moseby's research group in the Centre for Ecosystem Science, UNSW
# For more info, contact me at oakleigh.wilson05@gmail.com

# Set up ------------------------------------------------------------------
setwd("C:/Users/oaw001/OneDrive - University of the Sunshine Coast/MoesbyProject")
source("Scripts/config_global.R")

species <- "rabbit" # define which of the species we are wokring on
source(paste0("Scripts/config_", species, ".R")) # load in the specific configirations for this dataset

# Generating labelled data -------------------------------------------------
# Labelled data was generated using the scripts provided in the DevelopTrainingData folder
# all work was done by Brendan
# final annotations were provided to me and I compiled and explored them in each of the associated scripts

# the following step involved a lot of manual exploration but I have turned into a function for reproducibility
# inside the function is asome playing around and trialling, as well as saving the data
relabelled_data <- preparing_raw_data(species)

# Generating model ---------------------------------------------------------
features <- generate_features(relabelled_data, sample_rate, overlap_percent, window_length)
tuning_metrics <- tune_model(features, 
                             k_folds = 4, inits = 3, rounds = 5, 
                             model = "RF", 
                             bounds = "default",
                             target_classes = target_class_list,
                             optimisation_macro = "Target-Macro-Average",
                             optimisation_metric = "F1")

# averaged confusion matrix
cms <- tuning_metrics$confusion_matrics
cm_sum <- Reduce(`+`, lapply(cms, as.matrix))
agg_conf_matrix <- generate_confusion_plot(cm_sum)
ggsave(paste0("Output/", species, "/Classification/Aggregated_conf_matrix.png"), agg_conf_matrix, width = 13, height = 10)

# averaged performance 
target_performance <- mean(tuning_metrics$metrics$F1[tuning_metrics$metrics$Behaviour == "Target-Macro-Average"])
total_performance <- mean(tuning_metrics$metrics$F1[tuning_metrics$metrics$Behaviour == "Weighted-Macro-Average"])

# choose the final parameters
tuning_metrics$parameters
parameters <- list(mtry = 14, num_trees = 500, max_depth = 15) # pick based on the list

# make the final model
final_model <- generate_final_model(features, model = 'RF', parameters, target_classes = target_class_list)
save(final_model, file = paste0("Output/", species, "/Classification/Final_model.rds"))

# Generate predictions -----------------------------------------------------
# When have the unlabelled data... do here...

