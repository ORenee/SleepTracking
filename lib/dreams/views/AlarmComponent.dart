import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_alarm_clock/flutter_alarm_clock.dart';
import 'package:units/dreams/utils/DataValadation.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/schedule_view.dart';
import '../presenter/AlarmPresenter.dart';
import '../utils/Constants.dart';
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
  }

  @override
  void onAlarmCreateClicked(int hoursEntered, int minutesEntered) {
    //this gets the index of the last alarm used
    int lastAlarmIndex = AlarmList.alarmList.indexWhere((Alarm) => Alarm.isMostRecent);
    //this sets the values of that alarm
    AlarmList.alarmList[lastAlarmIndex].setAlarmValues(hoursEntered, minutesEntered);
    //this creates the alarm in the phones alarm app
    FlutterAlarmClock.createAlarm(hoursEntered, minutesEntered);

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
      appBar: navBar("Add Alarm", context),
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
                  color: AppColors.lightPink,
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
                  color: AppColors.lightPink,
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
          margin: const EdgeInsets.all(50),
          child: Column(
            children: [
              Center(
                child: PrimaryButton(
                  title: 'Create alarm',
                  onPress: () {
                    int hour;
                    int minutes;
                    hour = int.parse(_hourController.text);
                    minutes = int.parse(_minuteController.text);

                    //validates the hour and minute time to make sure it isnt out of bounds
	              //if the number is out of bounds, it sets it to the nearest min/max
	              //eg. if you enter "5:67" itll set the value to "5:59"
	              hour = DataValadation().checkAlarmHourTime(hour);
	              minutes = DataValadation().checkAlarmMinuteTime(minutes);

	              onAlarmCreateClicked(hour, minutes);
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 12, top: 30),
                child: SecondaryButton(
                    title: "Show all alarms",
                    onPress: () {
                      onAlarmViewClicked();
                    }
                ),
              )
            ],

          ),
        ),

    ])),
    );
  }

}