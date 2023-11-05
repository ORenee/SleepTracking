import 'package:flutter/material.dart';


class SleepData {

  late Duration timeAsleep; // needs to be late because it's defined within constructor
  DateTime bedTime;
  DateTime wakeUpTime;

  // constructor - auto assigns values to variables
  SleepData(this.bedTime, this.wakeUpTime){
    timeAsleep = wakeUpTime.difference(bedTime);
  }

  DateTime getBedTime(){
    return bedTime;
  }

  void setBedTime(DateTime newBedTime){
    this.bedTime = newBedTime;
  }

  DateTime getWakeUpTime(){
    return wakeUpTime;
  }

  void setWakeUpTime(DateTime newWakeUp){
    this.bedTime = newWakeUp;
  }

  Duration getTimeAsleep(){
    return timeAsleep;
  }

  void setTimeAsleep(int hours, int minutes){
    this.timeAsleep = Duration(days: 0, hours: hours, minutes: minutes);
  }


}