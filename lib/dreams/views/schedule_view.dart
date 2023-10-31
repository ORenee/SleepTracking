

/*
Schedule Psuedocode/layout:

monday:
{wake up time}
{go to sleep time}

tuesday:
{wake up time}
{go to sleep time}

... and so on

*/

class Day {

  Day(String Name) {
    dayName = Name;
  }

  String dayName = "";
  List<int> wakeUpTime = [];
  List<int> bedTime = [];

  void setWakeUpAlarm(int hour, int minute) {
    wakeUpTime = [hour, minute];
  }

  void setBedTimeAlarm(int hour, int minute) {
    bedTime = [hour, minute];
  }

  List<int> getWakeUpAlarm() {
    return wakeUpTime;
  }

  List<int> getBedTimeAlarm() {
    return bedTime;
  }

}

class Schedule {
  Day Monday = new Day("Monday");
  Day Tuesday = new Day("Tuesday");
  Day Wednesday = new Day("Wednesday");
  Day Thursday = new Day("Thursday");
  Day Friday = new Day("Friday");
  Day Saturday = new Day("Saturday");
  Day Sunday = new Day("Sunday");

}