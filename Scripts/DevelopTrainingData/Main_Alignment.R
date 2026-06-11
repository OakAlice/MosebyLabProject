# Main for alignment ------------------------------------------------------

## Set up ------------------------------------------------------------------
base_path <- "C:/Users/oaw001/OneDrive - University of the Sunshine Coast/BilbyGroup"
  
pacman:: p_load(av,
                data.table, 
                lubridate,
                plotly,
                stringr,
                shiny,
                tidyverse,
                patchwork)


# Extracting video information --------------------------------------------
# For the data with corrupted metadata, manually create the csv with the video start times and durations
# put this in the directory under Video_metadata.csv with the format as per the example
video_metadata <- fread(file.path("Data", "RabbitData", "Video_metadata.csv")) %>%
  mutate(start_time = as.POSIXct(gsub("`", "", start_time), format = "%d/%m/%Y %H:%M:%S", tz = "Australia/Sydney"))
  
# Rough alignment of the accelerometer and videos -------------------------
# use the manual slide bar to roughly align the videos with the accelerometer...
# Instructions in the Notes/VideoAlignment_Instructions.docx file
rstudioapi::navigateToFile(file = file.path("Scripts", "Alignment", "AccelDelayFinder.R"))

# Annotate the clipped segments of video ----------------------------------
# Use the matlab SyncStation to apply detailed labels
# these can be found in the Scripts/SyncStation folder
# Instructions continued in the Notes/VideoAlignment_Instructions.docx file
