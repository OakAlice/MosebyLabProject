# Generate the final model, to be used on the unlabelled data -------------
generate_final_model <- function(data, model = 'RF', parameters, target_classes = NULL){
  
  dt <- copy(data)
  
  clean_cols <- clean_features(data, var_threshold = 0.3, corr_threshold = 0.9)
  dt <- dt %>%
    select(c(!!!syms(clean_cols), "Activity")) %>%
    na.omit() %>%
    mutate(Activity = as.factor(Activity))
  
  # class-frequency weights
  class_freq <- table(dt$Activity)
  class_weights <- 1 / class_freq
  if (!is.null(target_classes)){ # if the target classes have been defined, weight them mroe
    # importance multipliers: 1 = neutral, >1 = more important
    importance <- setNames(rep(1, length(class_weights)), names(class_weights))
    importance[target_classes] <- 3
    class_weights <- class_weights * importance[names(class_weights)]
  }
  class_weights <- class_weights / sum(class_weights)
  weight <- as.numeric(class_weights[as.character(dt$Activity)])
  
  final_model <- ranger(
    dependent.variable.name = "Activity",
    data = dt,
    num.trees = parameters$num_trees,
    mtry = parameters$mtry,
    max.depth = parameters$max_depth,
    classification = TRUE,
    probability = TRUE,
    importance = "impurity",
    case.weights = weight
  )
  
  return(final_model)
}
