import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

class Database {

final database = FirebaseFirestore.instance.collection("SleepStats");

Database(){
}

List<SleepData> getSleepData(String username){
  List<SleepData> data = [];
  final docRef = database.where("Username", isEqualTo: username).get().then(
      (querySnapshot) {
        for(var docSnapShot in querySnapshot.docs){
          DateTime wakeUp = DateTime(docSnapShot["Year"], docSnapShot["Month"],
          docSnapShot["Day"], docSnapShot["WakeUpHour"], docSnapShot["WakeUpMin"]);
          DateTime bedTime = DateTime(docSnapShot["Year"], docSnapShot["Month"],
              docSnapShot["Day"], docSnapShot["bedTimeHour"], docSnapShot["BedTimeMin"]);
          data.add(SleepData(bedTime, wakeUp));
        }
      },
      onError: (e) => print("Error in getting sleep data from database: $e"),
  );
  return data;
}

}
