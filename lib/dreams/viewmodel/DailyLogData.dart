import 'SleepData.dart';

class DailyLogData {
  DateTime date;
  String username;
  SleepData sleepData;

  DailyLogData(
      this.date,
      this.username,
      this.sleepData,
  );
}