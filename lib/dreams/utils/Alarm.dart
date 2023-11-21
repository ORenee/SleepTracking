import 'AlarmList.dart';

class Alarm {
  Alarm(int hour, int minute, int dayOfWeek) {
    this.hour = hour;
    this.minute = minute;
    this.alarmTime = hour.toString() + ":" + minute.toString();
    this.dayOfWeek = dayOfWeek;
    dayOfWeekName = getDayOfWeekName(dayOfWeek);
  }
  Alarm.newAlarm(int dayOfWeek, bool isWake) {
    this.dayOfWeek = dayOfWeek;
    this.alarmTime = "No Alarm Set";
    this.isActive = false;
  }

  Alarm.initAlarm() {
    this.isActive = false;
    this.alarmTime = "No Alarm Set";
  }

  void setAlarmValues(int hour, int minute) {
    this.hour = hour;
    this.minute = minute;
    this.isActive = true;
    this.alarmTime = hour.toString() + ":" + minute.toString();
    dayOfWeekName = getDayOfWeekName(dayOfWeek);
  }

  int hour = 0;
  int minute = 0;
  //the alarm time formatted properly
  String alarmTime = "No Alarm Set";
  //used to see if the alarm is still active
  bool isActive = true;
  String dayOfWeekName = "";
  //represents what day of the week the alarm is for.
  //Monday is 0, Tuesday is 1, ... Sunday is 6.
  int dayOfWeek = 0;
  bool isWake = false;
  bool isMostRecent = false;

  int getAlarmIndex(int dayOfWeek, bool isWake) {
    int index = dayOfWeek;
    if (!isWake) index++;

    return index;
  }

  void setMostRecent() {
    this.isMostRecent = true;
  }

  int getDayOfWeek() {
    return this.dayOfWeek;
  }

  //getter method to assign the name of the day to its numerical counterpart
  String getDayOfWeekName(int dayOfWeek) {
    switch(dayOfWeek) {
      case 0:
        dayOfWeekName = "Monday";
        break;
      case 1:
        dayOfWeekName = "Tuesday";
        break;
      case 2:
        dayOfWeekName = "Wednesday";
        break;
      case 3:
        dayOfWeekName = "Thursday";
        break;
      case 4:
        dayOfWeekName = "Friday";
        break;
      case 5:
        dayOfWeekName = "Saturday";
        break;
      case 6:
        dayOfWeekName = "Sunday";
        break;
      default:
        dayOfWeekName = "No Alarm Set";
    }
    return dayOfWeekName;
  }

}

