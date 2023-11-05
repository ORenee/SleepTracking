import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:units/dreams/viewmodel/Database.dart';
import 'package:units/dreams/viewmodel/SleepData.dart';

import '../views/SleepStatsView.dart';
import '../viewmodel/dreams_viewmodel.dart';
import '../utils/dreams_constant.dart';
import '../utils/dreams_utils.dart';
import '../utils/StatsSeries.dart';
import 'package:charts_flutter/flutter.dart' as charts;

class SleepStatsPresenter {
  Future<List<StatsSeries>> getStatsData() async { List<StatsSeries> series = []; return series;}
  set statsDataView(StatsView value){}
}

class StatsPresenter implements SleepStatsPresenter{
  UNITSViewModel _viewModel = UNITSViewModel();
  StatsView _view = StatsView();
  Database database = Database();

  BasicPresenter() {
    this._viewModel = _viewModel;
    _loadUnit();
  }

  void _loadUnit() async{
    _viewModel.value = await loadValue();
    _viewModel.valueTime = await loadValue();
    // _view.updateUnit(_viewModel.value);
    // _view.updateTimeUnit(_viewModel.valueTime);
  }

  @override
  set statsDataView(StatsView value) {
    _view = value;
    // _view.updateUnit(_viewModel.value);
    // _view.updateTimeUnit(_viewModel.valueTime);
  }

  @override
  Future<List<StatsSeries>> getStatsData() async {
    final data = await database.getSleepData("reneeolds");
    print(" ---------------------------------- ");
    print(data.length);
    print(" ---------------------------------- ");


    charts.Color color = charts.ColorUtil.fromDartColor(Colors.green); //charts.Color.fromHex(code: "4EA217");
    final series = <StatsSeries>[StatsSeries(date: DateTime(2023, 10, 30), timeAsleep: 8, barColor: color),
      StatsSeries(date: DateTime(2023, 10, 31), timeAsleep: 7, barColor: color),
      StatsSeries(date: DateTime(2023, 11, 1), timeAsleep: 6, barColor: color)];
    return series;
  }

}