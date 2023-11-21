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
  void update() {
  }

  // int lastAlarmUsedIndex = 0;
  //
  // int getLastAlarmUsedIndex() {
  //   return this.lastAlarmUsedIndex;
  // }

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
  void update() {
    setState(() {
      //
    });
  }

  @override
  int getAlarmIndex(int dayOfWeek, bool isWake) {
    int index = dayOfWeek;
    if (!isWake) index++;
    lastAlarmUsedIndex = index;
    return index;
  }

  @override
  int lastAlarmUsedIndex = 0;

  @override
  int getLastAlarmUsedIndex() {
    return this.lastAlarmUsedIndex;
  }

  @override
  Widget build(BuildContext context) {
    String wakeTime = '9:00am';
    String sleepTime = '11:00pm';
    String alarmTime = "";
    int dayOfWeek = 0;
    bool isWake = false;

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
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 0),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 1),

              //tuesday
              buildRow(context, editButtonStyle, "Tuesday"),
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 2),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 3),

              //wednesday
              buildRow(context, editButtonStyle, "Wednesday"),
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 4),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 5),

              //thursday
              buildRow(context, editButtonStyle, "Thursday"),
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 6),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 7),

              //friday
              buildRow(context, editButtonStyle, 'Friday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 8),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 9),

              //saturday
              buildRow(context, editButtonStyle, 'Saturday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 10),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 11),

              //sunday
              buildRow(context, editButtonStyle, 'Sunday'),
              buildAlarmContainer(context, alarmTime, dayOfWeek, true, 12),
              buildAlarmContainer(context, alarmTime, dayOfWeek, false, 13),
          ],
        ),
      ),
    );
  }



  Container buildAlarmContainer(BuildContext context, String alarmTime, int dayOfWeek, bool isWake, int index) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(10.0),
      color: const Color(0xfffb607f),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          //AlarmList.alarmList[getAlarmIndex(dayOfWeek, isWake)].isMostRecent = true;
          AlarmList.alarmList[index].isMostRecent = true;
          //print(SchedulePage.alarmList.last.alarmTime + "***************");
          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
          })).then((_) {
            AlarmList.alarmList[index].isMostRecent = false;
            setState(() {
            });
            });
        },
        child: Text(
          //the line below sets the text displayed in each alarm
          // SchedulePage.alarmList.last.alarmTime,
          AlarmList.alarmList[index].alarmTime,
          //AlarmList.alarmList[getAlarmIndex(dayOfWeek, isWake)].alarmTime,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: Colors.white),
        ),
      ),
    );
  }

  //default row for the text and the edit button
  Row buildRow(BuildContext context, ButtonStyle editButtonStyle, String dayOfWeek) {
    return Row(
      children: [
        Text(dayOfWeek,
            style: Theme.of(context)
                .textTheme
                .headlineMedium!
                .copyWith(color: Colors.white)),
      ]
  );
  }

}

