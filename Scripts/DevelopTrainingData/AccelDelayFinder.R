# Interactive plot for finding the delay between video and accel ------------
# you'll need to do this manually
# every project will differ, but this is what worked for the impalas

# Functions ---------------------------------------------------------------
# get the video start and end time from any collar + video
get_predicted_video_times <- function(video_metadata, video_name){
 
  # get the speific metadata for this exact video
  video_start <- video_metadata[filename == video_name, start_time]
  video_duration <- video_metadata[filename == video_name, duration_sec]
  video_end <- video_start + seconds(video_duration)
  
  return(list(video_start = video_start,
              video_end = video_end,
              video_name = video_name))
}

# check this is the right segment and check the delay
# this value is derived from trial and error
# this shiny allows you to scroll up to a minute in either direction to find the match
# watch the video and try to align it. when you determine the delay, "clip" the relevant segment
plot_segment_app <- function(accel_data, video_start, video_end, clip_dir_path) {
  ui <- fluidPage(
    sliderInput("delay", "Drone delay (seconds):",
                min = -60, max = 60, value = 0, step = 1),
    actionButton("save", "Save clipped accel segment"),
    plotOutput("accelPlot")
  )
  server <- function(input, output, session) {
    # reactive expression to compute accel_segment based on current delay
    accel_segment_reactive <- reactive({
      Drone_delay <- input$delay
      video_start_local <- video_start + seconds(Drone_delay)
      video_end_local   <- video_end + seconds(Drone_delay)
      accel_segment <- accel_data[Timestamp >= video_start_local & Timestamp <= video_end_local]
      accel_segment[, X := accX]
      accel_segment[, Y := accY]
      accel_segment[, Z := accZ]
      accel_segment[, t_sec := as.numeric(Timestamp - video_start_local)]
      accel_segment[, t_minsec := sprintf("%d:%02d",
                                          as.integer(t_sec %/% 60),   # minutes
                                          as.integer(t_sec %% 60))]   # seconds
      accel_segment
    })
    # plot based on reactive accel_segment
    output$accelPlot <- renderPlot({
      accel_segment <- accel_segment_reactive()
      plot_data <- tidyr::pivot_longer(
        accel_segment,
        cols = c(X, Y, Z),
        names_to = "Axis",
        values_to = "Accel_g"
      )
      ggplot(plot_data, aes(x = t_sec, y = Accel_g, color = Axis)) +
        geom_line(alpha = 0.7) +
        labs(x = "Minutes since video start", y = "Acceleration (g)",
             title = paste0("Accelerometer Data (delay = ", input$delay, "s)")) +
        theme_minimal() +
        scale_x_continuous(
          labels = function(s) sprintf("%d:%02d", s %/% 60, s %% 60),
          breaks = scales::breaks_extended(8)
        )
    })
    # save when button is clicked
    observeEvent(input$save, {
      accel_segment <- accel_segment_reactive()
      # convert to MATLAB time
      matlab_origin <- 719529  # MATLAB datenum for 1970-01-01
      accel_segment[, time_matlab := as.numeric(Timestamp) / 86400 + matlab_origin]
      out <- accel_segment[, .(time_matlab, X, Y, Z)]
      
      # make the directory
      if (!dir.exists(clip_dir_path)) {
        dir.create(clip_dir_path, recursive = TRUE)
      }
      # save with delay in filename
      vid_save_name <- tools::file_path_sans_ext(video_name)
      out_file <- file.path(
        clip_dir_path,
        paste0(vid_save_name, "_delay", input$delay, "_clipped.csv")
      )
      fwrite(out, out_file)
      showNotification(paste("Saved:", out_file))
    })
  }
  shinyApp(ui, server)
}

# Code here ---------------------------------------------------------------
# set the variables here

videos_list <- list.files(file.path("Data", "RabbitData"), pattern = ".AVI", full.names = TRUE)
video_name <- video_metadata$filename[1]

# now run this code
video_details <- get_predicted_video_times(video_metadata, video_name)

# now pull out the rough accelerometer section (we pull out the entire relevant day)
accel_file <- file.path("Data", "RabbitData", "Shaka_PM28Jan to AM29Jan_S1.csv")
day_data <- fread(accel_file) %>% # and change over some of the variables to make it work
  mutate(Timestamp = as.POSIXct(Timestamp, format = "%d/%m/%Y %H:%M:%S", tz = "Australia/Sydney"))

# now using the video times, visualise the segment that we thinkkkk its going to be 
plot_segment_app(accel_data = day_data,
                 video_start = video_details$video_start, 
                 video_end = video_details$video_end,
                 clip_dir_path = file.path("RabbitData", "Clipped") # where to save the clipped accelerometer 
                 )

# play the video in another screen and fiddle around with the delay (sliding forwards and backwards) until they seem aligned
# when they match up (close enough) then hit save and it will store the clipped segment
# ready for annotation in matlab :)
