import 'package:flutter/material.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

import '../viewmodel/DailyLogData.dart';
import '../viewmodel/Database.dart';

class DailyLogPresenterBase {
  Database database = Database();

  void onSleepLogClicked(SleepData newData, DateTime date) { }
}

class DailyLogPresenter implements DailyLogPresenterBase {
  Database database = Database();

  @override
  void onSleepLogClicked(SleepData newData, DateTime date) {
    //SleepData newData = SleepData(asleepTime, awakeTime, hadDream, hadNightmare, sleepQuality, timesWokenUp);
    database.pushSleepData(DailyLogData(date, "katie sjobeck" ,newData)); // TODO: change username
  }

  Future<DailyLogData> getDailyLog(DateTime date, String username) async {
    return await database.createLogFromDatabase(date, username);
  }
}
