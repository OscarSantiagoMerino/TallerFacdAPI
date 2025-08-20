library(plumber)

#* @post /predict
#* @param age
#* @param fare
#* @param pclass
#* @param sex
function(age, fare, pclass, sex) {
  new_data <- data.frame(
    Age = as.numeric(age),
    Fare = as.numeric(fare),
    Pclass = as.factor(pclass),
    Sex = as.factor(sex)
  )
  modelo_log <- readRDS("modelo_log.rds")
  prob <- predict(modelo_log, new_data, type = "response")
  list(survived = ifelse(prob > 0.5, 1, 0))
}

