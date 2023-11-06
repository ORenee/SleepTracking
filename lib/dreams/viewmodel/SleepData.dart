import 'package:flutter/material.dart';
import 'package:units/dreams/utils/StatsSeries.dart';


class SleepData {

  late Duration timeAsleep; // needs to be late because it's defined within constructor
  TimeOfDay bedTime;
  TimeOfDay wakeUpTime;
  DateTime date;

  // constructor - auto assigns values to variables
  SleepData(this.date, this.bedTime, this.wakeUpTime){
    int bedTimeMinutes = (bedTime.hour * 60) + bedTime.minute;
    int wakeUpMinutes = (wakeUpTime.hour * 60) + wakeUpTime.minute;
    int minutesAsleep = 0;

    // Case 1: went to bed in the pm and woke up in the am the next day
    // calculate the difference from bedtime to midnight, then the difference from midnight to wakeup
    if(bedTime.hour > 12){ // check if bedtime is in pm
      minutesAsleep += 1440 - bedTimeMinutes; // 1439 is 23:59
      minutesAsleep += wakeUpMinutes;
    }
    // Case 2: went to bed and woke up the same day
    // calculate difference normally
    else{
      minutesAsleep = wakeUpMinutes - bedTimeMinutes;
    }
    timeAsleep = Duration(days: 0, hours: minutesAsleep ~/ 60, minutes: minutesAsleep % 60);
  }

  TimeOfDay getBedTime(){
    return bedTime;
  }

  void setBedTime(TimeOfDay newBedTime){
    this.bedTime = newBedTime;
  }

  TimeOfDay getWakeUpTime(){
    return wakeUpTime;
  }

  void setWakeUpTime(TimeOfDay newWakeUp){
    this.bedTime = newWakeUp;
  }

  Duration getTimeAsleep(){
    return timeAsleep;
  }

  void setTimeAsleep(int hours, int minutes){
    this.timeAsleep = Duration(days: 0, hours: hours, minutes: minutes);
  }

  DateTime getDate(){
    return date;
  }

  void setDate(DateTime newDate){
    date = newDate;
  }

}