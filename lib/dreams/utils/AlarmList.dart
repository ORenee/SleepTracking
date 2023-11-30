import 'Alarm.dart';

class AlarmList {


   ///Creates and initializes of List of Alarms, called alarmList.
   ///
   ///creates two alarms for each day of the week, one for wake and one for sleep
   ///
   ///each alarm is initalized with two values:
   ///
   ///int dayOfWeek,
   ///
   ///bool isWake.
   ///
   ///dayOfWeek starts at 0 for monday, 1 for tuesday... 6 for sunday.
   ///
   ///isWake signifies if it is the wake alarm or not
   static List<Alarm> alarmList = [
      //Monday Alarms
      new Alarm.newAlarm(0, true),
      new Alarm.newAlarm(0, false),
      //Tuesday Alarms
      new Alarm.newAlarm(1, true),
      new Alarm.newAlarm(1, false),
      //Wednesday Alarms
      new Alarm.newAlarm(2, true),
      new Alarm.newAlarm(2, false),
      //Thursday Alarms
      new Alarm.newAlarm(3, true),
      new Alarm.newAlarm(3, false),
      //Friday Alarms
      new Alarm.newAlarm(4, true),
      new Alarm.newAlarm(4, false),
      //Saturday Alarms
      new Alarm.newAlarm(5, true),
      new Alarm.newAlarm(5, false),
      //Sunday Alarms
      new Alarm.newAlarm(6, true),
      new Alarm.newAlarm(6, false),
   ];
  }