import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/JournalTag.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/utils/Constants.dart';
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/DreamData.dart';
import 'package:units/dreams/viewmodel/JournalEntryData.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';
import 'package:units/dreams/views/components/DailyJournalEntry.dart';

import 'DreamListItem.dart';
import 'HealthData.dart';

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
            data.add(createDailyLogFromDatabase(docSnapShot));
          }
          return data.toList(growable: true);
        },
        onError: (e) => print("Error in getting sleep data from database: $e"),
    );
    return data.toList(growable: true);
  }

  void pushData(DailyLogData data) {
    List<Map> mapJournalEntries = [];
    data.journalEntries.forEach(
      (journalEntry) {
        mapJournalEntries.add(journalEntry.toMap());
      }
    );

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
      TIMES_WOKEN_UP_FIELD : data.sleepData.timesWokenUp,
      CALORIES_CONSUMED_FIELD : data.healthData.calories,
      CAFFEINE_CONSUMED_FIELD : data.healthData.caffeine,
      SUGAR_CONSUMED_FIELD : data.healthData.sugar,
      HOURS_EXERCISED_FIELD : data.healthData.hoursExercised,
      MINUTES_EXERCISED_FIELD : data.healthData.minutesExercised,
      DREAM_TITLE_FIELD : data.dreamData.title,
      DREAM_DESCRIPTION_FIELD : data.dreamData.description,
      JOURNAL_ENTRIES_FIELD : mapJournalEntries
    });
  }

  // searches the database for a entry from the given user at a given date, and creates one with default values if none exists
  Future<DailyLogData> getDatabaseEntry(DateTime date, String username) async {
    DailyLogData data = DailyLogData(date, username, SleepData.empty(), HealthData.empty(), DreamData.empty(), []);
    await database.doc(getDocumentID(username, date)).get().then (
        (querySnapshot) {
          if(querySnapshot.exists) {
            data = createDailyLogFromDatabase(querySnapshot);
          }
        }
    );
    return data;
  }

  DailyLogData createDailyLogFromDatabase(DocumentSnapshot docSnapShot) {
    String username = docSnapShot.get(USERNAME_FIELD);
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

    String sleepQualityString = docSnapShot.get(SLEEP_QUALITY_FIELD);
    // converts string to Quality enum
    Quality sleepQuality = Quality.values.byName(sleepQualityString.toLowerCase());

    int caloriesConsumed = docSnapShot.get(CALORIES_CONSUMED_FIELD);
    int caffeineConsumed = docSnapShot.get(CAFFEINE_CONSUMED_FIELD);
    int sugarConsumed = docSnapShot.get(SUGAR_CONSUMED_FIELD);
    int hoursExercised = docSnapShot.get(HOURS_EXERCISED_FIELD);
    int minutesExercised = docSnapShot.get(MINUTES_EXERCISED_FIELD);

    String dreamTitle = docSnapShot.get(DREAM_TITLE_FIELD);
    String dreamDescription = docSnapShot.get(DREAM_DESCRIPTION_FIELD);

    List<JournalEntryData> journalEntries = [];

    // database stores object arrays as a list of Maps
    List<Map<String, dynamic>> mapJournalEntries = List<Map<String, dynamic>>.generate(
        docSnapShot.get(JOURNAL_ENTRIES_FIELD).length,
            (int index) => Map<String,dynamic>
            .from(docSnapShot.get(JOURNAL_ENTRIES_FIELD).elementAt(index)));

    // convert Maps to JournalEntryData and and them to the list
    mapJournalEntries.asMap().forEach(
      (index, map) {
        List<String> tagStrings = List<String>.from(map[JOURNAL_TAGS_FIELD]);
        List<JournalTag> tags = [];
        tagStrings.forEach((element) { tags.add(JournalTag.values.byName(element.toLowerCase())); });

        journalEntries.add(
          JournalEntryData(
            index,
            map[JOURNAL_TITLE_FIELD],
            map[JOURNAL_DESCRIPTION_FIELD],
            tags,
          )
        );
      }
    );


    return DailyLogData(
      date,
      username,
      SleepData(bedTime, wakeUp, hadDream, hadNightmare, sleepQuality, timesWokenUp),
      HealthData(caloriesConsumed, caffeineConsumed, sugarConsumed, hoursExercised, minutesExercised),
      DreamData(dreamTitle, dreamDescription),
      journalEntries
    );
  }

  String getDocumentID(String username, DateTime date) {
    return username + ": " + DateFormat("yyyy-MM-dd").format(date);
  }


  DreamListItem createDreamFromDatabase(DocumentSnapshot<Map<String, dynamic>> docSnapShot) {
    DateTime date = DateTime(docSnapShot.get(YEAR_FIELD) ?? "",
        docSnapShot.get(MONTH_FIELD) ?? "",
        docSnapShot.get(DAY_FIELD) ?? "");
    String title = docSnapShot.get(DREAM_TITLE_FIELD);
    String description = docSnapShot.get(DREAM_DESCRIPTION_FIELD);

    return DreamListItem(date, title, description);
  }

  Future<List<DreamListItem>> getAllDreams(String username) async {
    var data = <DreamListItem>{};

    final docRef = await database.where("Username", isEqualTo: username)
        .get().then(
          (querySnapshot) {
            String title;
        for(var docSnapShot in querySnapshot.docs){
          title = docSnapShot.get(DREAM_TITLE_FIELD);
          if(title.isNotEmpty){ // don't grab dreams that don't have titles
            data.add(createDreamFromDatabase(docSnapShot));
          }
        }
        return data.toList(growable: true);
      },
      onError: (e) => print("Error in getting dreams data from database: $e"),
    );
    return data.toList(growable: true);
  }

  Future<DreamListItem> getDream(String username, DateTime date) async {
    String title = "", description = "";
    int month, day, year;
    final docRef = await database.where("Username", isEqualTo: username).get().then(
      (querySnapshot) {
        for (var docSnapShot in querySnapshot.docs) {
          title = docSnapShot.get(DREAM_TITLE_FIELD);
          month = docSnapShot.get(MONTH_FIELD);
          day = docSnapShot.get(DAY_FIELD);
          year = docSnapShot.get(YEAR_FIELD);
          if (title.isNotEmpty &&
              month == date.month &&
              day == date.day &&
              year == date.year) {
            // don't grab dreams that don't have titles
            description = docSnapShot.get(DREAM_DESCRIPTION_FIELD);
            break;
          }
        }
      },
      onError: (e) => print("Error in getting dream data from database: $e"),
    );
    return DreamListItem(date, title, description);
  }
}
