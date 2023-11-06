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
  final docRef = await database.get().then(
      (querySnapshot) {
        for(var docSnapShot in querySnapshot.docs){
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
