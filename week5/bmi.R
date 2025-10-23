bmi <- function(weight_in_kg, height_in_cm){
        height_in_m <- height_in_cm / 100
        bmi <- weight_in_kg / (height_in_m ** 2)
        return(bmi)
}

weight_category <- function(bmi){
        if(bmi < 18.5) {
                return("Underweight")
        }
        else if(bmi < 25) {
                return("Healthy Weight")
        }
        else if(bmi < 30) {
                return("Overweight")
        }
        else if(bmi < 35) {
                return("Obese")
        }
        else if(bmi < 40) {
                return("Severely obese")
        }
        else {
                return("Morbidly obese")
        }
}



weight_category(bmi(100, 180))

# weight_category(bmi(200, 180)
