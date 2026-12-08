# Playing and working out the data ----------------------------------------

preparing_raw_data <- function(species){
  
  if (species == "rabbit"){
    
    raw_data <- fread("Data/rabbit/Labelled/Original_labelled_raw.csv") %>%
      rename(Time = time, 
             X = x, Y = y, Z = z, 
             ID = Individual,
             Original = Mechanical_Behaviour) %>%
      select(Time, ID, X, Y, Z, Original)
    
    # plot_data <- raw_data %>% rename(Activity = Original)
    # plotVolume(data = plot_data, frequency = 25, palette = more_colours)
    # plotTraceExamples(data = plot_data, 
    #                   behaviours = c("Fast_Locomotion", "Medium_Locomotion"), # unique(raw_data$Activity),
    #                   n_samples = 1000, n_col = 1)
    
    # combining classes
    cleaned_data <- raw_data %>%
      mutate(Activity = case_match(
        Original,
        c("Resting_Laying", "Resting_Splayed", "Resting_Sitting", "Pause") ~ "Stationary",
        c("Strange_Jump", "Big_Jump", "Small_Jump") ~ "Jump",
        c("Fast_Locomotion", "Medium_Locomotion") ~ "Medium_Locomotion",
        c("Bipedal_Vigilance", "Vigilance_Sniffing_Air") ~ "Vigilance",
        c("Transitional") ~ NA_character_,
        .default = Original
      )) %>%
      select(-Original) %>%
      na.omit()
    
    fwrite(cleaned_data, "Data/rabbit/Labelled/Cleaned_labelled_raw.csv")
    
    # now check the umap
    # features <- generate_features(cleaned_data, sample_rate, overlap_percent, window_length)
    # plotUMAP(features, minimum_distance = 0.1, num_neighbours = 15, 
    #             shape_metric = "euclidean", spread = 1, palette = contrast_colours)
    
    # and quickly summarise it for the methods
    summary <- data.table(
      Individuals = uniqueN(cleaned_data$ID),
      Duration_mins = (nrow(cleaned_data)/sample_rate)/60,
      Behaviours = uniqueN(cleaned_data$Activity)
    )
    fwrite(summary, "Data/rabbit/Labelled/Summary_of_labelled_raw.csv")
    
  } else if (species == "numbat"){
    
    # reading in the data from the original locations...
    # only going to do this once and then delete the extra files because I dont want the bloat
    # files <- list.files("Data/numbat/Labelled", pattern = "tagged", full.names = TRUE, recursive = TRUE)
    # data <- lapply(files, function(x){
    #   dt <- fread(x)
    #   dt$ID <- str_split(x, "/", simplify = TRUE)[5]
    #   dt <- dt %>% select(time, x, y, z, mech_behaviour, ID) %>%
    #     rename(Time = time, X = x, Y = y, Z = z, Original = mech_behaviour)
    #   
    #   dt
    # })
    # data <- rbindlist(data)
    # data <- na.omit(data)
    # data <- data %>% dplyr::filter(!Original == 0)
    # key <- fread("Data/numbat/Labelled/key.csv")
    # data <- merge(data, key, all.x = TRUE, by = "Original")
    # data <- data %>% select(-Original) %>% rename(Original = Label)
    # fwrite(data, "Data/numbat/Labelled/Original_labelled_raw.csv")
    
    raw_data <- fread("Data/numbat/Labelled/Original_labelled_raw.csv")
    
    # plot_data <- raw_data %>% rename(Activity = Original)
    # plotVolume(data = plot_data, frequency = 25, palette = more_colours)
    # plotTraceExamples(data = plot_data,
    #                   behaviours = unique(plot_data$Activity),
    #                   n_samples = 400, n_col = 3)
    
    cleaned_data <- raw_data %>%
      mutate(Activity = case_match(
        Original,
        c("Climb", "Climb_Down_Tree", "Climb_Tree", "Climb_Wall") ~ "Climb",
        c("Pause", "Resting_Sitting") ~ "Stationary",
        c("Scratching_Arm", "Scratching_foot", "Scratching_Wall_Or_Tree", "Shake_Head") ~ "Grooming",
        c("Bipedal_Vigilance", "Vigilance_Sniffing_Air") ~ "Vigilance",
        c("Sniffing_Ground", "Sniffing_Ground_Aggressively") ~ "Sniffing_Ground",
        c("Fast_Locomotion", "Medium_Locomotion") ~ "Medium_Locomotion",
        c("Half_Turn", "Pacing", "Scent_Mark_Scrape", "Rolling_Ground", "Chewing",
          "Small_Hop", "Small_Jump", "Strange_Jump", "Transitional", 'Rear_Up', "Jump_down") ~ "Other",
        .default = Original
      )) %>%
      select(-Original) %>%
      na.omit()
    fwrite(cleaned_data, "Data/numbat/Labelled/Cleaned_labelled_raw.csv")
    
    # checking the UMAP
    # features <- generate_features(cleaned_data, sample_rate, overlap_percent, window_length)
    # plotUMAP(features, minimum_distance = 0.1, num_neighbours = 15, 
    #              shape_metric = "euclidean", spread = 1, palette = contrast_colours)
    
    summary <- data.table(
      Individuals = uniqueN(cleaned_data$ID),
      Duration_mins = (nrow(cleaned_data)/sample_rate)/60,
      Behaviours = uniqueN(cleaned_data$Activity)
    )
    fwrite(summary, "Data/numbat/Labelled/Summary_of_labelled_raw.csv")
    
  }
  
  return(cleaned_data)
}

