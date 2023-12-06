import 'package:flutter/material.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/viewmodel/DreamData.dart';
import 'package:units/dreams/viewmodel/HealthData.dart';
import 'package:units/dreams/viewmodel/JournalEntryData.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

import '../viewmodel/DailyLogData.dart';
import '../viewmodel/Database.dart';

class DailyLogPresenterBase {
  Future<DailyLogData> getDailyLog(DateTime date, String username) async { return DailyLogData.empty();}
  void onSleepLogClicked(DailyLogData dailyLogData, SleepData sleepData) {}
  void onHealthLogClicked(DailyLogData dailyLogData, HealthData healthData) {}
  void onDreamLogClicked(DailyLogData dailyLogData, DreamData healthData) {}
  void onJournalEntryLogClicked(DailyLogData dailyLogData, JournalEntryData journalEntryData) {}
  void onJournalEntryDeleteClicked(DailyLogData dailyLogData, JournalEntryData journalEntryData) {}
}

class DailyLogPresenter implements DailyLogPresenterBase {
  Database database = Database();

  @override
  Future<DailyLogData> getDailyLog(DateTime date, String username) async {
    return await database.getDatabaseEntry(date, username);
  }

  @override
  void onSleepLogClicked(DailyLogData dailyLogData, SleepData sleepData) {
    dailyLogData.sleepData = sleepData;
    /*
      need to push health and journal data even if only sleep log is clicked so
      all fields will appear in the database entry, otherwise an error will be
      thrown if we try to look for a field that doesn't exist because it wasn't
      pushed in the first place
    */
    database.pushData(dailyLogData);
  }

  @override
  void onHealthLogClicked(DailyLogData dailyLogData, HealthData healthData) {
    dailyLogData.healthData = healthData;
    database.pushData(dailyLogData);
  }

  @override
  void onDreamLogClicked(DailyLogData dailyLogData, DreamData dreamData) {
    dailyLogData.dreamData = dreamData;
    database.pushData(dailyLogData);
  }

  @override
  void onJournalEntryLogClicked(DailyLogData dailyLogData, JournalEntryData journalEntryData) {
    int entryIndex = dailyLogData.journalEntries.indexWhere((element) => element.id == journalEntryData.id);
    // if entry already exists edit the existing one, otherwise add a new entry
    if(entryIndex == -1)
      dailyLogData.journalEntries.add(journalEntryData);
    else
      dailyLogData.journalEntries[entryIndex] = journalEntryData;

    database.pushData(dailyLogData);
  }

  @override
  void onJournalEntryDeleteClicked(DailyLogData dailyLogData, JournalEntryData journalEntryData) {
    int entryIndex = dailyLogData.journalEntries.indexWhere((element) => element.id == journalEntryData.id);
    if(entryIndex != -1)
      dailyLogData.journalEntries.removeAt(entryIndex);
    database.pushData(dailyLogData);
  }

}
