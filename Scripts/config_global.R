# Global config for the whole project -------------------------------------

# packages
pacman::p_load(
  tidyverse, 
  data.table,
  caret,
  future,
  future.apply,
  tsfeatures,
  rBayesianOptimization,
  ranger,
  smotefamily,
  dtwclust,
  matrixStats,
  uwot,
  cluster,
  glmmTMB,
  marginaleffects,
  colorspace
)

# Functions
source(file = file.path("Scripts", "DevelopModel", "exploration_plots.R"))
source(file = file.path("Scripts", "DevelopModel", "generate_features.R"))
source(file = file.path("Scripts", "DevelopModel", "preprocessing.R"))
source(file = file.path("Scripts", "DevelopModel", "performance_testing.R"))
source(file = file.path("Scripts", "DevelopModel", "generate_final_model.R"))
source(file = file.path("Scripts", "DevelopModel", "tune_model.R"))
source(file = file.path("Scripts", "DevelopModel", "make_predictions.R"))
source(file = file.path("Scripts", "DevelopModel", "methods_report.R"))
source(file = file.path("Scripts", "DevelopModel", "ecological_analyses.R"))

# Custom plotting
my_theme <- function() {
  theme_minimal(base_size = 10, base_family = "serif") +
    theme(
      panel.border = element_rect(color = "black", linewidth = 1.5, fill = NA),
      panel.grid.major = element_blank(),
      panel.grid.minor = element_blank(),
      plot.background  = element_rect(fill = "transparent", colour = NA),
      panel.background = element_rect(fill = "transparent", colour = NA),
      axis.line = element_line(color = "black"),
      axis.ticks = element_line(color = "black"),
      axis.title = element_text(size = 20),
      axis.text = element_text(size = 10) 
    )
}
more_colours <- c(
  "firebrick3", "tomato", "coral", "darkorange2", "sienna3", "tan2", "rosybrown1",
  "goldenrod2", "lemonchiffon2", "khaki2", "gold1",
  "springgreen3", "darkseagreen4", "seagreen", "olivedrab4", "darkcyan", "aquamarine3", "palegreen3",
  "skyblue4", "deepskyblue3", "cornflowerblue", "powderblue", "royalblue4", "slateblue2", "lightslateblue", "lightcyan4",
  "purple4", "mediumpurple3", "mediumorchid", "plum", "orchid3", "thistle",
  "deeppink3", "hotpink", "lightpink1",
  "mistyrose3", "lavenderblush2", "seashell2"
)
