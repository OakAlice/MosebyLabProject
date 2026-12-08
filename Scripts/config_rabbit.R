# Config file for the rabbit data -------------------------------------------

# variables
set.seed(1000)

available_axes <- c("X", "Y", "Z")
metadata_cols <- c("Activity", "ID", "Time", "win_id")
target_col <- "Activity"
type <- "multiclass"


# these are the behaviours I have been asked to prioritise
target_class_list <- c("Digging") 

sample_rate <- 50
window_length <- 2
overlap_percent <- 0
set.seed(1000)

sampling_dates <- fread("Notes/Metadata.csv") %>%
  mutate(Start = as.Date(as.character(DeploymentStart), format = "%d.%m.%Y"),
         End = as.Date(as.character(DeploymentEnd), format = "%d.%m.%y")) %>%
  select(CollarNumber, Start, End)
path_to_calinfo <- "Notes/Metadata.csv"

collars <- c("Collar_22", "Collar_23", "Collar_24", "Collar_25")
# "Collar_11", "Collar_12", "Collar_14", 
# "Collar_2", "Collar_15", "Collar_3", "Collar_5", "Collar_6" , "Collar_7", "Collar_8")


hpo_bounds <- list(
  mtry = c(2, 20),
  max_depth = c(5, 30),
  number_trees = c(100, 1000)
)
