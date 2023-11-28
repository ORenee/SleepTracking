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

  String? validatePassword(String input) {
    RegExp regex =
    RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
    if (input.isEmpty) {
      print('Please enter password'); //TODO: make the return values actually be what i want it to be
    } else {
      if (regex.hasMatch(input)) {
        print('success');
      }
      else if (!regex.hasMatch(input)) {
          print('failure');
      } else {
        return null;
      }
    }
  }



  @override
  void initState() {
    super.initState();
    setState(() {
    });

  }

  //main block of code for the Schedule
  @override
  Widget build(BuildContext context) {
    String alarmTime = "No Alarm Set";

    final ButtonStyle editButtonStyle = ElevatedButton.styleFrom(
      //alignment: Align
      padding: EdgeInsets.all(12),
    );

    return MaterialApp(
      home: Scaffold(
        appBar: navBar("Schedule", context),
        endDrawer: hamburgerMenu(context),
        backgroundColor: Color(0xff83C760),
        body: ListView(
          children: [
              //monday
              buildRow(context, editButtonStyle, 'Monday'),
              buildAlarmContainer(context, alarmTime, 0),
              buildAlarmContainer(context, alarmTime, 1),

              //tuesday
              buildRow(context, editButtonStyle, "Tuesday"),
              buildAlarmContainer(context, alarmTime, 2),
              buildAlarmContainer(context, alarmTime, 3),

              //wednesday
              buildRow(context, editButtonStyle, "Wednesday"),
              buildAlarmContainer(context, alarmTime, 4),
              buildAlarmContainer(context, alarmTime, 5),

              //thursday
              buildRow(context, editButtonStyle, "Thursday"),
              buildAlarmContainer(context, alarmTime, 6),
              buildAlarmContainer(context, alarmTime, 7),

              //friday
              buildRow(context, editButtonStyle, 'Friday'),
              buildAlarmContainer(context, alarmTime, 8),
              buildAlarmContainer(context, alarmTime, 9),

              //saturday
              buildRow(context, editButtonStyle, 'Saturday'),
              buildAlarmContainer(context, alarmTime, 10),
              buildAlarmContainer(context, alarmTime, 11),

              //sunday
              buildRow(context, editButtonStyle, 'Sunday'),
              buildAlarmContainer(context, alarmTime, 12),
              buildAlarmContainer(context, alarmTime, 13),
          ],
        ),
      ),
    );
  }


  /*
      default container for the Schedule. Each container takes in alarmTime and index.
      alarmTime is printed as the text for the alarm.
      index is the index of where the specific alarm is in the AlarmList
   */
  Container buildAlarmContainer(BuildContext context, String alarmTime, int index) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(10.0),
      color: const Color(0xfffb607f),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {

          String p = "P!";

          validatePassword(p);

          AlarmList.alarmList[index].isMostRecent = true; //sets the alarm to be the most recent
          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
          })).then((_) {
            //using .then, once you return from the alarm setting page, refresh the state to display the new data
            AlarmList.alarmList[index].isMostRecent = false; //after the alarm is set, removes the most recent tag
            setState(() { //refreshes the state
            });
            });
        },
        child: Text(
          //the line below sets the text displayed in each alarm
          AlarmList.alarmList[index].alarmTime,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: Colors.white),
        ),
      ),
    );
  }

  //default row for the dayOfWeek text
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

