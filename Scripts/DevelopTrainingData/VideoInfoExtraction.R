# Video and accel information extraction ----------------------------------

video_info <- data.frame()  # Reset for each
for (video in videos_list) {
  filename <- basename(video)
  dirname <- basename(dirname(video))
    
  Video_mtime <- file.info(video)$mtime
  Dur_video_sec <- av_media_info(video)$duration
    
  # Create temporary dataframe for this video
  temp_video_info <- data.frame(
    camera = dirname,
    filename = filename,
    mtime = Video_mtime,
    duration_sec = Dur_video_sec,
    stringsAsFactors = FALSE
  )
  
  # Conversions to the timestamps -------------------------------------------
  # this will be unique to the camera you're working with
  temp_video_info$start_time <- as.POSIXct(NA, tz = "UTC")
  temp_video_info$timezone <- NA 
  
  if (grepl("Example", dirname)) { # this is the conversion for the data I provided as an example
    # strip the video time out of the name
    time_string <- strsplit(filename, "_")[[1]][2]
    temp_video_info$start_time <- as.POSIXct(time_string, format = "%Y%m%d%H%M%S", tz = "UTC")
    temp_video_info$timezone <- "UTC"
    temp_video_info$date <- as.Date(temp_video_info$start_time)
      
  } else if (grepl("Courtney", dirname)){
    
    print("For the camera trap data as part of Courtney's data, the timestamps have all been
          corrupted/lost and therefore times were extracted manually from the videos (timestamp display)")
    print("please manually extract and save to the directory under Video_metadata.csv")
  }

  # Append to this individuals video info
  video_info <- rbind(video_info, temp_video_info)
}
video_info

# save results
if (!grepl("Courtney", dirname)){
  fwrite(video_info, file.path(dirname, "Video_metadata.csv"))
}
