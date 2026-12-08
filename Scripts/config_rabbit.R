# Config file for the rabbit data -------------------------------------------

# variables
set.seed(1000)

available_axes <- c("X", "Y", "Z")
metadata_cols <- c("Activity", "ID", "Time", "win_id")
target_col <- "Activity"
type <- "multiclass"

# these are the behaviours I have been asked to prioritise
target_class_list <- c("Sniffing_Ground", "Vigilance", "Resting", "Tunnel_Digging", "Scratch_Digging") 

sample_rate <- 25
window_length <- 1
overlap_percent <- 0
set.seed(1000)

hpo_bounds <- list(
  mtry = c(2, 20),
  max_depth = c(5, 30),
  number_trees = c(100, 1000)
)
