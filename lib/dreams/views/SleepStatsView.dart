import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/views/DailyLogView.dart';
import 'package:units/dreams/views/AddDreamView.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/SleepLogView.dart';
import 'package:units/dreams/views/schedule_view.dart';
import '../presenter/SleepStatsPresenter.dart';
import '../utils/Constants.dart';
import '../utils/StatsSeries.dart';
import '../views/components/StatsChart.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../views/components/CustomWidgets.dart';
import 'package:firebase_auth/firebase_auth.dart';


class SleepStatsPage extends StatefulWidget {
  final SleepStatsPresenterBase presenter;

  SleepStatsPage(this.presenter) : super();

  @override
  _SleepStatsPageState createState() => _SleepStatsPageState();
}

class SleepStatsView {
  Future<void> getStatsData() async {}
}

class _SleepStatsPageState extends State<SleepStatsPage>
    implements SleepStatsView {
  List<StatsSeries> statsData = <StatsSeries>[];

  @override
  Future<void> getStatsData() async {
    statsData = await this.widget.presenter.getStatsData();
  }

  final _auth = FirebaseAuth.instance;
  dynamic user;
  late String userEmail;

  void getCurrentUserEmail() async {
    user = _auth.currentUser!;
    userEmail = user.email;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("Statistics", context,
            onPress: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          SchedulePage()));
            }
          ),
        endDrawer: hamburgerMenu(context),
        backgroundColor: AppColors.lightPink,
        body: ListView(children: [
          FutureBuilder(
              future: getStatsData(), // populate sleep stats from database
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  print("Error with getting sleep data from database");
                }
                return Container(
                    margin: const EdgeInsets.all(25.0),
                    padding: const EdgeInsets.all(15.0),
                    decoration: BoxDecoration(color: AppColors.white),
                    child: Column(children: [
                      StatsChart(
                        // chart for sleep data
                        data: statsData,

                      ),
                      SizedBox(height: 30),
                      PrimaryButton(
                        title: "Add sleep data",
                        onPress: () {
                          getCurrentUserEmail();
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      // TODO: add option to choose what day you are editing
                                      DailyLogPage(DailyLogPresenter(), DateTime.now(), userEmail)));
                        },
                      ),
                    ]));
              }),
          Container(
            // sleep journal box
              margin: const EdgeInsets.all(25.0),
              padding: const EdgeInsets.all(15.0),
              decoration: BoxDecoration(color: AppColors.white),
              child: Center(
                child: Column(
                  children: <Widget>[
                    Text('Sleep Journal',
                        style: TextStyle(
                          // your text
                            fontSize: 26.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    SizedBox(height: 40),
                    PrimaryButton(
                      title: "Add dream",
                      onPress: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AddDreamsPage(new DreamsPresenter(), 0)));
                      },
                    ),
                    SizedBox(height: 40),
                    PrimaryButton(
                      title: "View",
                      onPress: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    DreamsPage(new DreamsPresenter())));
                      },
                    ), // your button beneath text
                  ],
                ),
              )),
          Container(
            // health info box
              margin: const EdgeInsets.all(25.0),
              padding: const EdgeInsets.all(15.0),
              decoration: BoxDecoration(
                color: AppColors.white,
              ),
              child: Center(
                child: Column(
                  children: <Widget>[
                    Text('Health Information',
                        style: TextStyle(
                          // your text
                            fontSize: 26.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    SizedBox(height: 30),
                    PrimaryButton(
                      title: "View",
                      onPress: () {
                        // TODO: navigate to view health info page
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    SleepStatsPage(new SleepStatsPresenter())));
                      },
                    ),
                  ],
                ),
              )),
        ]));
  }
}