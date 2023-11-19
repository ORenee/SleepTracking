import 'package:flutter/material.dart';
import 'package:charts_flutter/flutter.dart' as charts;
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/StatsSeries.dart';

import '../../utils/Constants.dart';

class StatsChart extends StatelessWidget {
  final List<StatsSeries> data;

  StatsChart({required this.data});
  @override
  Widget build(BuildContext context) {
    List<charts.Series<StatsSeries, String>> series = [
      charts.Series(
          id: "Stats",
          data: data,
          domainFn: (StatsSeries series, _) => DateFormat('EEEE').format(series.date), // displays day of the week name
          measureFn: (StatsSeries series, _) => series.timeAsleep,
          colorFn: (StatsSeries series, _) => charts.ColorUtil.fromDartColor(AppColors.green),
      )
    ];

    return Container(
      height: 500,
      padding: const EdgeInsets.only(left: 0, top: 0, right: 0, bottom: 9.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.only(left: 0, top: 0, right: 0, bottom: 9.0),
          child: Column(
            children: <Widget>[
              Text(
                "Time Asleep - Week",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Expanded(
                child: charts.BarChart(series, animate: true),
              )
            ],
          ),
        ),
      ),
    );
  }

}