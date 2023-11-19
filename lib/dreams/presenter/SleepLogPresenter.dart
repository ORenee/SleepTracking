import 'package:flutter/material.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

import '../viewmodel/Database.dart';

class SleepLogPresenterBase {
  Database database = Database();

  void onLogClicked(
      TimeOfDay asleepTime,
      TimeOfDay awakeTime,
      DateTime date,
      bool hadDream,
      bool hadNightmare,
      Quality sleepQuality,
      int timesWokenUp
  ) {

  }
}

class SleepLogPresenter implements SleepLogPresenterBase {
  Database database = Database();

  @override
  void onLogClicked(
      TimeOfDay asleepTime,
      TimeOfDay awakeTime,
      DateTime date,
      bool hadDream,
      bool hadNightmare,
      Quality sleepQuality,
      int timesWokenUp
  ) {
    SleepData newData = SleepData(asleepTime, awakeTime, date, hadDream, hadNightmare, sleepQuality, timesWokenUp);
    database.pushSleepData(newData, "katie sjobeck"); // TODO: change
  }
}
