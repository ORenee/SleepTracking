import 'package:units/dreams/viewmodel/DreamData.dart';

import 'HealthData.dart';
import 'SleepData.dart';

class DailyLogData {
  DateTime date;
  String username;
  SleepData sleepData;
  HealthData healthData;
  DreamData dreamData;
  // TODO: add list of journal entries

  // constructor - auto assigns values to variables
  DailyLogData(
      this.date,
      this.username,
      this.sleepData,
      this.healthData,
      this.dreamData
  );

  // empty constructor - assigns default values to variables
  DailyLogData.empty():
    date = DateTime.now(),
    username = "",
    sleepData = SleepData.empty(),
    healthData = HealthData.empty(),
    dreamData = DreamData.empty();
}
