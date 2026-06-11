# Quick code to explore the data ------------------------------------------
# this is very basic, I generally mess around for ages, visulaising differently

# Functions ---------------------------------------------------------------
plotTraceExamples <- function(behaviours, data, n_samples, n_col) {
  
  plots <- purrr::map(behaviours, function(behaviour) {
    tryCatch(plot_behaviour(behaviour, n_samples, data),
             error = function(e) { message("Skipping ", behaviour, ": ", e$message); NULL })
  }) %>% purrr::compact()
  
  list(plots = plots, grid_plot = cowplot::plot_grid(plotlist = plots, ncol = n_col))
}

plot_behaviour <- function(behaviour, n_samples, data) {
  df <- data %>%
    dplyr::filter(Activity == behaviour) %>%
    group_by(ID, Activity) %>%
    slice(1:n_samples) %>%
    mutate(relative_time = row_number())
  
  if (nrow(df) == 0) stop("No data available for behaviour: ", behaviour)
  
  ggplot(df, aes(x = relative_time)) +
    geom_line(aes(y = x, color = "x")) +
    geom_line(aes(y = y, color = "y")) +
    geom_line(aes(y = z, color = "z")) +
    scale_color_manual(values = c(x = "salmon", y = "seagreen", z = "darkblue"), guide = "none") +
    labs(title = behaviour, x = NULL, y = NULL) +
    facet_wrap(~ ID, nrow = 1, scales = "free_x") +
    theme_minimal() +
    theme(panel.grid = element_blank(), axis.text.x = element_blank(), axis.text.y = element_blank())
}

generate_random_colors <- function(n) rgb(runif(n), runif(n), runif(n))

plotActivityByID <- function(data, frequency) {
  plot_data <- data %>%
    count(ID, Activity) %>%
    filter(Activity != "") %>%
    mutate(minutes = (n / frequency) / 60)
  
  plot <- ggplot(plot_data, aes(x = Activity, y = minutes, fill = as.factor(ID))) +
    geom_bar(stat = "identity") +
    scale_fill_manual(values = generate_random_colors(n_distinct(data$ID))) +
    labs(x = "Activity", y = "minutes") +
    theme_minimal() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1),
          panel.border = element_rect(color = "black", fill = NA),
          panel.grid = element_blank())
  
  list(plot = plot, stats = plot_data)
}

# Code --------------------------------------------------------------------
# load in all the accelerometer data and just changing it to the format my function expects
data <- fread(file.path("Data", "RabbitData", "Accel_Annotated_Combined_Final.csv")) %>%
  rename(ID = Individual,
         Activity = Mechanical_Behaviour) # change between columns to plot whichever one
plotTraceExamples(behaviours = unique(data$Activity), # the behaviours to plot
                  data, 
                  n_samples = 10000, # samples from each ID x Activity to plot
                  n_col = 3) # this is just for displaying

# Volume ------------------------------------------------------------------
vol <- data %>% count(ID, Activity)
ggplot(vol, aes(x = Activity, y = n, fill = as.factor(ID))) +
  geom_bar(stat = "identity", position = "stack") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, vjust = 0.5, hjust=1))


# Update the behavioural labels -------------------------------------------
# here is where you combine behaviours, remove others, etc.
# save in a new cleaned file with columns:
# Time, ID, Activity, x, y, z
