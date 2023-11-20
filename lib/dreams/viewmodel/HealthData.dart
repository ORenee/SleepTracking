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
}
