import 'Alarm.dart';

class AlarmList {

   //static List<Alarm>? alarmList;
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

   // String getAlarmTime(AlarmList list, int dayOfWeek, bool isWake) {
   //    int index = dayOfWeek;
   //    if (!isWake) index++;
   //
   //    return list.alarm[index].alarmTime;
   // }

   // ??????? Jet did this, but i was never sure what he was trying to do
   // static List<Alarm> getAlarmList(){
   //    if (alarmList == null) {
   //       alarmList = [];
   //    }
   //    return alarmList !;
   // }



  }