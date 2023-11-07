import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

class Database {

final database = FirebaseFirestore.instance.collection("SleepStats");
/* Database details
 * - times are always in army time
 * - times are stored as minutes (ex. 10:30am would be 630 minutes, 11:00pm would be 1380 minutes)
 * - to get hours, do int division ( x ~/ y in dart)
 * - to get minutes, do remainder ( x % y )
 */

Future<List<SleepData>> getSleepData(String username) async {
  var data = <SleepData>{};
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

          int bedTimeMinutes = docSnapShot.get("BedTimeMin") ?? "";
          TimeOfDay bedTime = TimeOfDay(hour: bedTimeMinutes ~/ 60, minute: bedTimeMinutes % 60);

          DateTime date = DateTime(docSnapShot.get("Year") ?? "",
            docSnapShot.get("Month") ?? "",
            docSnapShot.get("Day") ?? "");

          data.add(SleepData(date, bedTime, wakeUp));
        }
        return data.toList(growable: true);
      },
      onError: (e) => print("Error in getting sleep data from database: $e"),
  );
  return data.toList(growable: true);
}

}
