import 'package:flutter/material.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

import '../viewmodel/DailyLogData.dart';
import '../viewmodel/Database.dart';

class DailyLogPresenterBase {
  Future<DailyLogData> getDailyLog(DateTime date, String username) async { return DailyLogData.empty();}
  void onSleepLogClicked(SleepData newData, DateTime date, String username) { }
}

class DailyLogPresenter implements DailyLogPresenterBase {
  Database database = Database();

  @override
  Future<DailyLogData> getDailyLog(DateTime date, String username) async {
    return await database.getDatabaseEntry(date, username);
  }

  @override
  void onSleepLogClicked(SleepData newData, DateTime date, String username) {
    database.pushSleepData(DailyLogData(date, username, newData)); // TODO: change username
  }
}
