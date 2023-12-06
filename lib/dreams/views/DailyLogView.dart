import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/utils/Constants.dart';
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

class _DailyLogPageState extends State<DailyLogPage> with SingleTickerProviderStateMixin implements DailyLogView {
  DailyLogData log = DailyLogData.empty();
  late TabController _tabController;
  final List<String> titleList = ["Journal", "Sleep", "Health", "Dreams"];
  late String currentTitle;

  Future<void> getDailyLogData() async {
    log = await widget.presenter.getDailyLog(widget.date, widget.username);
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, initialIndex: widget.initialIndex, vsync: this);
    _tabController.addListener(() { changeTitle(); });
    currentTitle = titleList.elementAt(widget.initialIndex);
  }

  // This function is called, every time active tab is changed to update the nav bar title
  void changeTitle() {
    setState(() {
      // get index of active tab & change current appbar title
      currentTitle = titleList[_tabController.index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar(
          currentTitle,
          context,
          tabBar: TabBar(
            controller: _tabController,
            indicatorColor: AppColors.green,
            tabs: [
              Tab(icon: Icon(Icons.library_books)), // Daily journal
              Tab(icon: Icon(Icons.bed)), // Sleep data
              Tab(icon: Icon(Icons.monitor_heart)), // Health data,
              Tab(icon: Icon(Icons.cloud)), // Dream data
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: AppColors.darkGreen,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return DailyLogPage(widget.presenter, widget.date.subtract(Duration(days: 1)), "katie sjobeck");
                  }));
                },
                icon: Icon(Icons.arrow_back_outlined),
                color: AppColors.white,
              ),
              Text(
                DateFormat("EEEE MMMM d, y").format(widget.date),
                style: TextStyle(fontSize: 20, color: AppColors.white),
              ),
              IconButton(
                onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return DailyLogPage(widget.presenter, widget.date.add(Duration(days: 1)), "katie sjobeck");
                  }));
                },
                icon: Icon(Icons.arrow_forward_outlined),
                color: AppColors.white
              ),
            ],
          ),
        ),
        endDrawer: hamburgerMenu(context),
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.lightPink,
        body: FutureBuilder(
            future: getDailyLogData(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                print("Error with getting sleep data from database");
              }
              return TabBarView(
                controller: _tabController,
                children: [ // Pages must be in the same order as their corresponding tabs
                  DailyJournalLogPage(log.journalEntries, (newData) { widget.presenter.onJournalEntryLogClicked(log, newData); }, (deletedEntry) {widget.presenter.onJournalEntryDeleteClicked(log, deletedEntry); }),
                  SleepLogPage(log.sleepData, (newData) { widget.presenter.onSleepLogClicked(log, newData); }),
                  HealthLogPage(log.healthData, (newData) { widget.presenter.onHealthLogClicked(log, newData); }),
                  DreamLogPage(log.dreamData, (newData) { widget.presenter.onDreamLogClicked(log, newData); }),
                ],
              );
            }
        ),
      );
  }
}
