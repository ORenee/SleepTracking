import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_alarm_clock/flutter_alarm_clock.dart';
import 'package:units/dreams/views/schedule_view.dart';
import '../presenter/AlarmPresenter.dart';
import '../views/AlarmView.dart';
import '../viewmodel/AlarmViewModel.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../utils/AlarmList.dart';
import '../utils/Alarm.dart';

class AlarmHomePage extends StatefulWidget {
  final AlarmPresenter presenter;

  AlarmHomePage(this.presenter);

  @override
  _AlarmHomePageState createState() => _AlarmHomePageState();
}

class _AlarmHomePageState extends State<AlarmHomePage> implements AlarmView {

  @override
  void initState() {
    super.initState();
    this.widget.presenter.alarmView = this;
    print(SchedulePage.alarmList.isEmpty);
  }

  @override
  void onAlarmCreateClicked(int hoursEntered, int minutesEntered) {
    //SchedulePage.alarmList.last.setAlarmValues(hoursEntered, minutesEntered);
    int lastAlarmIndex = AlarmList.alarmList.indexWhere((Alarm) => Alarm.isMostRecent);
    AlarmList.alarmList[lastAlarmIndex].setAlarmValues(hoursEntered, minutesEntered);
    print(AlarmList.alarmList[lastAlarmIndex].alarmTime + "------------------");
    FlutterAlarmClock.createAlarm(hoursEntered, minutesEntered);
    //this.widget.presenter.onAlarmCreateClicked(hoursEntered, minutesEntered);
  }

  @override
  void onAlarmViewClicked() {
    this.widget.presenter.onAlarmViewClicked();
  }

  // creating text editing controller to take hour
  // and minute as input
  TextEditingController _hourController = TextEditingController();
  TextEditingController _minuteController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navBar("Add Alarm"),
      endDrawer: hamburgerMenu(context),
      body: Center(
          child: Column(children: <Widget>[
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 40,
              width: 60,
              decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(11)),
              child: Center(
                child: TextField(
                  controller: _hourController,
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
            SizedBox(width: 20),
            Container(
              height: 40,
              width: 60,
              decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(11)),
              child: Center(
                child: TextField(
                  controller: _minuteController,
                  keyboardType: TextInputType.number,
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.all(25),
          child: TextButton(
            child: const Text(
              'Create alarm',
              style: TextStyle(fontSize: 20.0),
            ),
            onPressed: () {
              int hour;
              int minutes;
              hour = int.parse(_hourController.text);
              minutes = int.parse(_minuteController.text);

              onAlarmCreateClicked(hour, minutes);
            },
          ),
        ),
        ElevatedButton(
          onPressed: () {
            onAlarmViewClicked();
          },
          child: const Text(
            'Show Alarms',
            style: TextStyle(fontSize: 20.0),
          ),
        ),
    ])),
    );
  }

}