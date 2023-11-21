
import 'package:flutter/material.dart';
import 'package:units/dreams/viewmodel/Database.dart';

import '../views/SleepStatsView.dart';
import '../utils/StatsSeries.dart';
import 'package:charts_flutter/flutter.dart' as charts;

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

  @override
  Future<List<StatsSeries>> getStatsData() async {
    final data = await database.getSleepData("katie sjobeck");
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
