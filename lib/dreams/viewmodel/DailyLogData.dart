import 'SleepData.dart';

class DailyLogData {
  DateTime date;
  String username;
  SleepData sleepData;
  // TODO: add health data

  // constructor - auto assigns values to variables
  DailyLogData(
      this.date,
      this.username,
      this.sleepData,
  );

  // empty constructor - assigns default values to variables
  DailyLogData.empty():
    date = DateTime.now(),
    username = "",
    sleepData = SleepData.empty();
}