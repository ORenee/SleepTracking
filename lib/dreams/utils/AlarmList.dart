import 'Alarm.dart';

class AlarmList {

   static List<Alarm>? alarmList;

   // ???????
   static List<Alarm> getAlarmList(){
      if (alarmList == null) {
         alarmList = [];
      }
      return alarmList !;
   }



   // int sortDayOfWeek() {
   //    alarmList.sort((a,b) => a)
   //
   //    return dayOfWeek;
   // }


   // Alarm selectAlarm(int dayOfWeek) {
   //
   //    if (AlarmList.alarmList.first.alarmTime == "No Alarm Set") {
   //       return alarmList.first;
   //    } //end if
   //    else {
   //          switch(dayOfWeek) {
   //             case 0:
   //                dayOfWeekName = "Monday";
   //                break;
   //             case 1:
   //                dayOfWeekName = "Tuesday";
   //                break;
   //             case 2:
   //                dayOfWeekName = "Wednesday";
   //                break;
   //             case 3:
   //                dayOfWeekName = "Thursday";
   //                break;
   //             case 4:
   //                dayOfWeekName = "Friday";
   //                break;
   //             case 5:
   //                dayOfWeekName = "Saturday";
   //                break;
   //             case 6:
   //                dayOfWeekName = "Sunday";
   //                break;
   //             default:
   //                dayOfWeekName = "No Alarm Set";
   //          }
   //
   //
   //    }
   // }

}