import 'AlarmList.dart';


/*
    Default constructor for the Alarm.
    Sets the values to the entered parameters
 */
class Alarm {
  Alarm(int hour, int minute, int dayOfWeek) {
    this.hour = hour;
    this.minute = minute;
    this.alarmTime = hour.toString().padLeft(2, '0') + ":" + minute.toString().padLeft(2, '0');
    this.dayOfWeek = dayOfWeek;
    dayOfWeekName = getDayOfWeekName(dayOfWeek);
  }

  /*
      Constructor for a new alarm with no alarmTime.
   */
  Alarm.newAlarm(int dayOfWeek, bool isWake) {
    this.dayOfWeek = dayOfWeek;
    this.alarmTime = "No Alarm Set";
    this.isActive = false;
  }

  /*
      sets the alarm values to the given parameters
   */
  void setAlarmValues(int hour, int minute) {
    this.hour = hour;
    this.minute = minute;
    this.isActive = true;
    this.alarmTime = hour.toString().padLeft(2, '0') + ":" + minute.toString().padLeft(2, '0');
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


  /*
      returns the index of the alarm
   */
  int getAlarmIndex(int dayOfWeek, bool isWake) {
    int index = dayOfWeek;
    if (!isWake) index++;

    return index;
  }

  /*
      Sets the alarm to be the most recent alarm
   */
  void setMostRecent() {
    this.isMostRecent = true;
  }

  /*
    returns the int dayOfWeek value
    dayOfWeek starts at 0 for monday, 1 for tuesday, ... 6 for sunday
  */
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

