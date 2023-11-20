import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';
import 'package:units/dreams/views/DailyJournalLogView.dart';
import 'package:units/dreams/views/HealthLogView.dart';
import 'package:units/dreams/views/SleepLogView.dart';

import 'components/Navigation.dart';

class DailyLogView {

}

class DailyLogPage extends StatefulWidget {
  final DailyLogPresenter presenter; // TODO: switch to using base

  DailyLogPage(this.presenter) : super();

  @override
  _DailyLogPageState createState() => _DailyLogPageState();
}

class _DailyLogPageState extends State<DailyLogPage> {
  //final EatingHabitsPresenter presenter;
  DailyLogData log = DailyLogData(DateTime.now(), "katie sjobeck", SleepData.empty());

  // TODO: change name
  Future<void> getStatsData() async {
    log = await widget.presenter.getDailyLog(DateTime.now(), "katie sjobeck");
    print("TIMES WOKEN UP" + log.sleepData.timesWokenUp.toString());
  }

  @override
  Widget build(BuildContext context) {// TODO
    return DefaultTabController(
      initialIndex: 1,
      length: 3,
      child: Scaffold(
        appBar: navBar(
          DateFormat("EEEE MMMM d, y").format(log.date),
          const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.library_books)), // Daily journal
              Tab(icon: Icon(Icons.bed)), // Sleep data
              Tab(icon: Icon(Icons.monitor_heart)), // Health data
            ],
          ),
        ),
        endDrawer: hamburgerMenu(context),
        resizeToAvoidBottomInset: false,
        body: FutureBuilder(
          future: getStatsData(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              print("Error with getting sleep data from database");
            }
            return TabBarView(
              children: [ // Pages must be in the same order as their corresponding tabs
                DailyJournalLogPage(),
                SleepLogPage(log.sleepData, (data) {widget.presenter.onSleepLogClicked(data, log.date);}),
                HealthLogPage(),
              ],
            );
          }
        ),
      ),
    );
  }
}