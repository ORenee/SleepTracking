
import 'package:units/dreams/views/AlarmView.dart';

import '../views/AlarmComponent.dart';
import '../viewmodel/AlarmViewModel.dart';
import 'package:flutter_alarm_clock/flutter_alarm_clock.dart';
import '../views/schedule_view.dart';
import '../utils/Alarm.dart';

class AlarmPresenter {
  void onAlarmCreateClicked(int hoursEntered, int minutesEntered) {}
  void onAlarmViewClicked() {}
  set alarmView(AlarmView value) {}
}


class BasicAlarmPresenter implements AlarmPresenter {
  AlarmViewModel _alarmViewModel = AlarmViewModel();
  AlarmView _alarmView = AlarmView();

  BasicAlarmPresenter() {
    this._alarmViewModel = _alarmViewModel;
  }

  @override
  set alarmView(AlarmView value) {
    _alarmView = value;
  }

  @override
  void onAlarmCreateClicked(int hoursEntered, int minutesEntered) {
    SchedulePage.alarmList.last.setAlarmValues(hoursEntered, minutesEntered);
    print(SchedulePage.alarmList.last.alarmTime + "++++++++++++");
    FlutterAlarmClock.createAlarm(hoursEntered, minutesEntered);
  }

  @override
  void onAlarmViewClicked() {
    FlutterAlarmClock.showAlarms();
  }
}