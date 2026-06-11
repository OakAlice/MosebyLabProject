# Generate features from the raw data -------------------------------------
available_axes <- c("x", "y", "z") # change these to the name of your axes
if(!file.exists(file.path("Data", "RabbitData", "FeatureLabelledData.csv"))){
  
  selected_data <- fread(file.path(base_path, "Data", "RabbitData", "CleanedlLabelledData.csv"))

  ## NOTE TO SELF: I should update this so it only generates across continuous data
  
  generated_features <- list()
  for (id in unique(selected_data$ID)){
    data <- selected_data %>% 
      dplyr::filter(ID == id) %>% 
      as.data.table() %>%
      arrange(Time)
    
    feature_data <- processDataPerID(id_raw_data = data, 
                                     features_type = c("timeseries", "statistical"), 
                                     window_length = desired_window, # this is in seconds, 
                                     sample_rate = sample_rate, 
                                     overlap_percent = desired_overlap)
    
    generated_features[[id]] <- feature_data
  }
  features <- bind_rows(generated_features)
  as.data.table(features)
  
  # save this
  fwrite(features, file.path(base_path, "Data", "LabelledData", paste0("FeatureLabelledData.csv")))
} else {
  print("features already generated")
}
