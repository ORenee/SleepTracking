import '../utils/Quality.dart';

class HealthData {
  int calories;
  int caffeine;
  int sugar;
  int hoursExercised;
  int minutesExercised;

  // constructor - auto assigns values to variables
  HealthData(
    this.calories,
    this.caffeine,
    this.sugar,
    this.hoursExercised,
    this.minutesExercised
  );

  int getCaloriesConsumed(){
    return calories;
  }

  int getCaffeineConsumed(){
    return caffeine;
  }

  int getSugarConsumed(){
    return sugar;
  }

  int getHoursExercised(){
    return hoursExercised;
  }

  int getMinutesExercised(){
    return minutesExercised;
  }
}
