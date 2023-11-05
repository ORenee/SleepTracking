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

Database(){
}

Future<List<SleepData>> getSleepData(String username) async {
  var data = <SleepData>{};
  final docRef = database.get().then(
      (querySnapshot) {
        for(var docSnapShot in querySnapshot.docs){
          int wakeUpTotal = docSnapShot.get('WakeTimeMin') ?? ""; // database stores times in minutes
          DateTime wakeUp = DateTime(docSnapShot.get("Year") ?? "",
              docSnapShot.get("Month") ?? "",
              docSnapShot.get("Day") ?? "",
              wakeUpTotal ~/ 60,
              wakeUpTotal % 60);
          int bedTimeTotal = docSnapShot.get("BedTimeMin") ?? "";
          DateTime bedTime = DateTime(docSnapShot.get("Year") ?? "",
              docSnapShot.get("Month") ?? "",
              docSnapShot.get("Day") ?? "",
              bedTimeTotal ~/ 60,
              bedTimeTotal % 60);
          data.add(SleepData(bedTime, wakeUp));
          print(data.length);
        }
        return data.toList(growable: true);
      },
      onError: (e) => print("Error in getting sleep data from database: $e"),
  );
  return data.toList(growable: true);
}

}
