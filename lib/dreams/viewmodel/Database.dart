import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/utils/Constants.dart';
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

class Database {

final database = FirebaseFirestore.instance.collection("SleepStats");
  /* Database details
   * - times are always in army time
   * - times are stored as minutes (ex. 10:30am would be 630 minutes, 11:00pm would be 1380 minutes)
   * - to get hours, do int division ( x ~/ y in dart)
   * - to get minutes, do remainder ( x % y )
   */

Future<List<DailyLogData>> getSleepData(String username) async {
  var data = <DailyLogData>{};
  DateTime todaysDate = DateTime.now();
  DateTime lastWeek = todaysDate.subtract(Duration(days: 7));
  bool sameMonth = todaysDate.month == lastWeek.month;

  /* Query gets all data from past week
   * Where clauses cannot check more than one field on the database.
   * Because of this, the initial database grab gets all stats from the month(s) the past week is in
  */
  final docRef = await database.where("Username", isEqualTo: username) // get the data for this user
    .where(Filter.or(
      Filter("Month", isGreaterThanOrEqualTo: lastWeek.month), // month is either last month (week spans across two months)
      Filter("Month", isLessThanOrEqualTo: todaysDate.month))) // or month is the current month
    .get().then(
      (querySnapshot) {
        if(querySnapshot.size <= 0){
          return <SleepData>[];
        }
        List<QueryDocumentSnapshot<Map<String, dynamic>>> pastWeekData = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
        for(var element in querySnapshot.docs) {
          bool add = (sameMonth // CASE 1: if in the same month, get dates from this year and in the last week
              && element.get("Year") == todaysDate.year
              && element.get("Day") <= todaysDate.day
              && element.get("Day") >= lastWeek.day)
              ||
              (!sameMonth && // CASE 2: if not in the same month, dates are from last month or dates are from this month
                  (element.get("Year") == lastWeek.year // last month
                      && element.get("Month") == lastWeek.month
                      && element.get("Day") >= lastWeek.day) // just need to get the rest of the days in the month
                  ||
                  (element.get("Year") == todaysDate.year // this month
                      && element.get("Month") == todaysDate.month
                      && element.get("Day") <= todaysDate.day) // just need to get all previous days in the month
              );
          if(add){
            pastWeekData.add(element);
          }
        }
        for(var docSnapShot in pastWeekData){
          int wakeUpMinutes = docSnapShot.get('WakeTimeMin') ?? ""; // database stores times in minutes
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
            Quality sleepQuality;
            switch(sleepQualityString) {
              case "Excellent":
                sleepQuality = Quality.excellent;
                break;
              case "Very Good":
                sleepQuality = Quality.veryGood;
                break;
              case "Good":
                sleepQuality = Quality.good;
                break;
              case "Decent":
                sleepQuality = Quality.decent;
                break;
              case "Poor":
                sleepQuality = Quality.poor;
                break;
              case "Terrible":
                sleepQuality = Quality.terrible;
                break;
              default:
                sleepQuality = Quality.excellent;
            }

            data.add(
              DailyLogData(
                  date,
                  username,
                  SleepData(bedTime, wakeUp, hadDream, hadNightmare, sleepQuality, timesWokenUp)
              )
            );
          }
          return data.toList(growable: true);
        },
        onError: (e) => print("Error in getting sleep data from database: $e"),
    );
    return data.toList(growable: true);
  }

  void pushSleepData(DailyLogData data) {
    // TODO: add key for data with username and date(future sprint)
    database.doc(getDocumentID(data.username, data.date)).set({
      USERNAME_FIELD : data.username,
      DAY_FIELD : data.date.day,
      MONTH_FIELD : data.date.month,
      YEAR_FIELD : data.date.year,
      BED_TIME_FIELD : data.sleepData.timeToMinutes(data.sleepData.bedTime),
      WAKE_TIME_FIELD : data.sleepData.timeToMinutes(data.sleepData.wakeUpTime),
      HAD_DREAM_FIELD : data.sleepData.hadDream,
      HAD_NIGHTMARE_FIELD : data.sleepData.hadNightmare,
      SLEEP_QUALITY_FIELD : data.sleepData.sleepQuality.name,
      TIMES_WOKEN_UP_FIELD : data.sleepData.timesWokenUp
    });
  }

  // searches the database for a entry from the given user at a given date, and creates one with default values if none exists
  Future<DailyLogData> createLogFromDatabase(DateTime date, String username) async {
    DailyLogData test = DailyLogData(date, username, SleepData.empty());
    await database.doc(getDocumentID(username, date)).get().then (
        (querySnapshot) {
          if(querySnapshot.exists) {
            test = DailyLogData(
                date,
                username,
                SleepData(
                  TimeOfDay.now(),
                  TimeOfDay.now(),
                  true,
                  true,
                  Quality.poor,
                  5
                )
            );
          }
        }
    );
    return test;
  }

  String getDocumentID(String username, DateTime date) {
    return username + ": " + DateFormat("yyyy-MM-dd").format(date);
  }
}
