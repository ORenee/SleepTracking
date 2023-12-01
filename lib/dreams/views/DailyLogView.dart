import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/HealthData.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';
import 'package:units/dreams/views/DailyJournalLogView.dart';
import 'package:units/dreams/views/DreamLogView.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/HealthLogView.dart';
import 'package:units/dreams/views/SleepLogView.dart';

import 'components/Navigation.dart';

class DailyLogView {
  Future<void> getDailyLogData() async { }
}

class DailyLogPage extends StatefulWidget {
  final DailyLogPresenter presenter;
  final DateTime date;
  final String username;
  final int initialIndex;

  DailyLogPage(this.presenter, this.date, this.username, [this.initialIndex = 1]) : super();

  @override
  _DailyLogPageState createState() => _DailyLogPageState();
}

class _DailyLogPageState extends State<DailyLogPage> implements DailyLogView {
  DailyLogData log = DailyLogData.empty();

  Future<void> getDailyLogData() async {
    log = await widget.presenter.getDailyLog(widget.date, widget.username);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: this.widget.initialIndex,
      length: 4,
      child: Scaffold(
        appBar: navBar(
          DateFormat("EEEE MMMM d, y").format(widget.date), context,
          tabBar: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.library_books)), // Daily journal
              Tab(icon: Icon(Icons.bed)), // Sleep data
              Tab(icon: Icon(Icons.monitor_heart)), // Health data
              Tab(icon: Icon(Icons.cloud)), // Dream data
            ],
          ),
        ),
        endDrawer: hamburgerMenu(context),
        resizeToAvoidBottomInset: false,
        body: FutureBuilder(
          future: getDailyLogData(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              print("Error in dailylogview");
            }
            return TabBarView(
              children: [ // Pages must be in the same order as their corresponding tabs
                DailyJournalLogPage(),
                SleepLogPage(log.sleepData, (newData) {widget.presenter.onSleepLogClicked(log, newData);}),
                HealthLogPage(log.healthData, (newData) { widget.presenter.onHealthLogClicked(log, newData);}),
                DreamLogPage(log.dreamData, (newData) { widget.presenter.onDreamLogClicked(log, newData);}),
              ],
            );
          }
        ),
      ),
    );
  }
}
