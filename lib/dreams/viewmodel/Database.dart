import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:units/dreams/utils/SleepQuality.dart';
import 'package:units/dreams/utils/constants.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

class Database {
  //static

final database = FirebaseFirestore.instance.collection("SleepStats");
  /* Database details
   * - times are always in army time
   * - times are stored as minutes (ex. 10:30am would be 630 minutes, 11:00pm would be 1380 minutes)
   * - to get hours, do int division ( x ~/ y in dart)
   * - to get minutes, do remainder ( x % y )
   */
  Future<List<SleepData>> getSleepData(String username) async {
    var data = <SleepData>{};
    final docRef = await database.get().then(
        (querySnapshot) {
          for(var docSnapShot in querySnapshot.docs) {
            int wakeUpMinutes = docSnapShot.get(WAKE_TIME_FIELD) ?? ""; // database stores times in minutes
            TimeOfDay wakeUp = TimeOfDay(hour: wakeUpMinutes ~/ 60, minute: wakeUpMinutes % 60);

            int bedTimeMinutes = docSnapShot.get(BED_TIME_FIELD) ?? "";
            TimeOfDay bedTime = TimeOfDay(hour: bedTimeMinutes ~/ 60, minute: bedTimeMinutes % 60);

            DateTime date = DateTime(docSnapShot.get(YEAR_FIELD) ?? "",
              docSnapShot.get(MONTH_FIELD) ?? "",
              docSnapShot.get(DAY_FIELD) ?? "");

            bool hadDream = docSnapShot.get(HAD_DREAM_FIELD);
            bool hadNightmare = docSnapShot.get(HAD_NIGHTMARE_FIELD);
            int timesWokenUp = docSnapShot.get(TIMES_WOKEN_UP_FIELD);

            // TODO: make this conversion better(future sprint, once it is actually used)
            String sleepQualityString = docSnapShot.get(SLEEP_QUALITY_FIELD);
            SleepQuality sleepQuality;
            switch(sleepQualityString) {
              case "Excellent":
                sleepQuality = SleepQuality.excellent;
                break;
              case "Very Good":
                sleepQuality = SleepQuality.veryGood;
                break;
              case "Good":
                sleepQuality = SleepQuality.good;
                break;
              case "Decent":
                sleepQuality = SleepQuality.decent;
                break;
              case "Poor":
                sleepQuality = SleepQuality.poor;
                break;
              case "Terrible":
                sleepQuality = SleepQuality.terrible;
                break;
              default:
                sleepQuality = SleepQuality.excellent;
            }

            data.add(SleepData(bedTime, wakeUp, date, hadDream, hadNightmare, sleepQuality, timesWokenUp));
          }
          return data.toList(growable: true);
        },
        onError: (e) => print("Error in getting sleep data from database: $e"),
    );
    return data.toList(growable: true);
  }

  void pushSleepData(SleepData data, String username) {
    // TODO: add key for data with username and date(future sprint)
    database.doc().set({
      USERNAME_FIELD : username,
      DAY_FIELD : data.date.day,
      MONTH_FIELD : data.date.month,
      YEAR_FIELD : data.date.year,
      BED_TIME_FIELD : data.timeToMinutes(data.bedTime),
      WAKE_TIME_FIELD : data.timeToMinutes(data.wakeUpTime),
      HAD_DREAM_FIELD : data.hadDream,
      HAD_NIGHTMARE_FIELD : data.hadNightmare,
      SLEEP_QUALITY_FIELD : data.sleepQuality.name,
      TIMES_WOKEN_UP_FIELD : data.timesWokenUp
    });
  }
}
