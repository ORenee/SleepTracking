import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/SleepLogPresenter.dart';
import 'package:units/dreams/views/SleepLogView.dart';
import 'package:units/dreams/views/components/Constants.dart';
import '../presenter/SleepStatsPresenter.dart';
import '../utils/StatsSeries.dart';
import '../views/components/StatsChart.dart';
import 'package:units/dreams/views/components/Navigation.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("Statistics"),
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
                      StatsChart(// chart for sleep data
                        data: statsData,
                      ),
                      SizedBox(height: 30),
                      addDreamButton(),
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
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    SizedBox(height: 30),
                    addDreamButton(), // your button beneath text
                    SizedBox(height: 30),
                    viewJournalButton(), // your button beneath text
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
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    SizedBox(height: 30),
                    viewHealthButton(), // your button beneath text
                  ],
                ),
              )),
        ]));
  }

  ElevatedButton addDreamButton() {
    return primaryButton();
  }

  ElevatedButton primaryButton() {
    return ElevatedButton(
    onPressed: () {
      Navigator.push(context,MaterialPageRoute(builder: (context) => SleepLogPage(new SleepLogPresenter())));
      },
    style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkPink,
        textStyle: TextStyle(color: AppColors.white)),
    child: Text(
      'Add sleep data',
      style: TextStyle(fontSize: 16.9),
    ),
  );
  }

  ElevatedButton viewJournalButton() {
    return ElevatedButton(
      onPressed: getStatsData, // TODO: navigate to dream journal overview
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent.shade700,
          textStyle: TextStyle(color: Colors.white70)),
      child: Text(
        'View',
        style: TextStyle(fontSize: 16.9),
      ),
    );
  }

  ElevatedButton viewHealthButton() {
    return ElevatedButton(
      onPressed: getStatsData, // TODO: navigate to health information overview
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent.shade700,
          textStyle: TextStyle(color: Colors.white70)),
      child: Text(
        'View',
        style: TextStyle(fontSize: 16.9),
      ),
    );
  }
}
