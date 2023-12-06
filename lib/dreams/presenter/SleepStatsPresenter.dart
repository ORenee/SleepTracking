
import 'package:flutter/material.dart';
import 'package:units/dreams/viewmodel/Database.dart';

import '../views/SleepStatsView.dart';
import '../utils/StatsSeries.dart';
import 'package:charts_flutter/flutter.dart' as charts;
import 'package:firebase_auth/firebase_auth.dart';


class SleepStatsPresenterBase {
  Future<List<StatsSeries>> getStatsData() async { return <StatsSeries>[];}
  set statsDataView(SleepStatsView value){}
}

class SleepStatsPresenter implements SleepStatsPresenterBase{
  SleepStatsView _view = SleepStatsView();
  Database database = Database();


  @override
  set statsDataView(SleepStatsView value) {
    _view = value;
  }

  final _auth = FirebaseAuth.instance;
  dynamic user;
  late String userEmail;

  void getCurrentUserEmail() async {
    user = _auth.currentUser!;
    userEmail = user.email;
  }

  @override
  Future<List<StatsSeries>> getStatsData() async {
    getCurrentUserEmail();
    final data = await database.getSleepData(userEmail);
    List<StatsSeries> series = <StatsSeries>[];
    StatsSeries currentSeries;
    data.forEach((element){
      currentSeries = StatsSeries(date: element.date,
          timeAsleep: element.sleepData.getTimeAsleep().inHours);
      series.add(currentSeries);
    });

    return series;
  }
}
