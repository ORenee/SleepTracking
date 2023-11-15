class Alarm {
  Alarm(int hour, int minute) {
    this.hour = hour;
    this.minute = minute;
    this.alarmTime = hour.toString() + ":" + minute.toString();
  }

  int hour = 0;
  int minute = 0;
  String alarmTime = "00:00";

}

