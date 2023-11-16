import 'package:flutter/material.dart';
import '../presenter/AlarmPresenter.dart';
import 'AlarmComponent.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../utils/Alarm.dart';
import '../utils/AlarmList.dart';



class SchedulePage extends StatefulWidget {
  SchedulePage({Key? key}) : super(key: key);
  static List<Alarm> alarmList = AlarmList.alarmList;
  @override
  _HomePageState createState() => _HomePageState();
}


class _HomePageState extends State<SchedulePage> {

  @override
  void initState() {
    super.initState();
    setState(() {

    });

  }

  @override
  Widget build(BuildContext context) {
    String wakeTime = '9:00am';
    String sleepTime = '11:00pm';
    String alarmTime = "";
    int dayOfWeek = 0;

    final ButtonStyle editButtonStyle = ElevatedButton.styleFrom(
      //alignment: Align
      padding: EdgeInsets.all(12),
    );

    return MaterialApp(
      home: Scaffold(
        appBar: navBar("Schedule"),
        endDrawer: hamburgerMenu(context),
        backgroundColor: Color(0xff83C760),
        body: ListView(
          children: [
              //monday
              buildRow(context, editButtonStyle, 'Monday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),


              //tuesday
              buildRow(context, editButtonStyle, "Tuesday"),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),

            //wednesday

              buildRow(context, editButtonStyle, "Wednesday"),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),

                  //thursday
              buildRow(context, editButtonStyle, "Thursday"),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),

                  //friday
              buildRow(context, editButtonStyle, 'Friday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),

            //saturday
              buildRow(context, editButtonStyle, 'Saturday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),

              //sunday
              buildRow(context, editButtonStyle, 'Sunday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
              buildAlarmContainer(context, alarmTime, dayOfWeek),
          ],
        ),
      ),
    );
  }



  Container buildAlarmContainer(BuildContext context, String alarmTime, int dayOfWeek) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(10.0),
      color: const Color(0xfffb607f),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          SchedulePage.alarmList.add(new Alarm.newAlarm(dayOfWeek));
          print(SchedulePage.alarmList.last.alarmTime + "***************");
          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
          }));
        },
        child: Text(
          //the line below sets the text displayed in each alarm
          SchedulePage.alarmList.last.alarmTime,

          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: Colors.white),
        ),
      ),
    );
  }


  //default container for each weekday, the only difference between these two is...
  //wether it is for sleepTime or wakeTime
  // Container buildSleepContainer(BuildContext context, String sleepTime, int dayOfWeek) {
  //   return Container(
  //     padding: const EdgeInsets.all(8.0),
  //     margin: const EdgeInsets.all(10.0),
  //     color: Color(0xfffb607f),
  //     alignment: Alignment.center,
  //     child: TextButton(
  //       onPressed: () {
  //         Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
  //           return AlarmHomePage(AlarmPresenter());
  //         }));
  //       },
  //       child: Text(
  //         sleepTime,
  //         style: Theme.of(context)
  //             .textTheme
  //             .headlineMedium!
  //             .copyWith(color: Colors.white),
  //       ),
  //     ),
  //   );
  // }
  //
  // Container buildWakeContainer(BuildContext context, String wakeTime) {
  //   return Container(
  //     padding: const EdgeInsets.all(8.0),
  //     margin: const EdgeInsets.all(10.0),
  //     color: Color(0xfffb607f),
  //     alignment: Alignment.center,
  //     child: TextButton(
  //       onPressed: () {
  //         Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
  //           return AlarmHomePage(AlarmPresenter());
  //         }));
  //       },
  //       child: Text(
  //         wakeTime,
  //         style: Theme.of(context)
  //             .textTheme
  //             .headlineMedium!
  //             .copyWith(color: Colors.white),
  //       ),
  //     ),
  //   );
  // }

  //default row for the text and the edit button
  Row buildRow(BuildContext context, ButtonStyle editButtonStyle, String dayOfWeek) {
    return Row(
      children: [
        Text(dayOfWeek,
            style: Theme.of(context)
                .textTheme
                .headlineMedium!
                .copyWith(color: Colors.white)),
        Spacer(),
        ElevatedButton(
          style: editButtonStyle,
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
            }));},
          child:
          Text('Edit Schedule'),
        ),
      ]
  );
  }

}

