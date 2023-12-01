import 'package:flutter/material.dart';
import 'package:charts_flutter/flutter.dart' as charts;
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/StatsSeries.dart';

import '../../utils/Constants.dart';

class StatsChart extends StatelessWidget {
  List<StatsSeries> data;
  String lastWeekText = "";
  String todayText = "";

  StatsChart({required this.data}){
    DateTime today = DateTime.now();
    DateTime curDay = today.subtract(Duration(days: 7));
    lastWeekText = DateFormat("M/d").format(curDay);
    todayText = DateFormat("M/d").format(today);

    List<StatsSeries> fullWeekData = [];
    while(!curDay.isAfter(today)){
      if(data.any((element) => element.date.day == curDay.day)){
        fullWeekData.add(data.firstWhere((element) => element.date.day == curDay.day));
      }
      else{
        fullWeekData.add(StatsSeries(date: curDay, timeAsleep: 0));
      }
      curDay = curDay.add(Duration(days: 1));
    }
    data = fullWeekData;
  }

  
  @override
  Widget build(BuildContext context) {
    List<charts.Series<StatsSeries, String>> series = [
      charts.Series(
          id: "Stats",
          data: data,
          domainFn: (StatsSeries series, _) => DateFormat(DateFormat.ABBR_WEEKDAY).format(series.date), // displays day of the week name
          measureFn: (StatsSeries series, _) => series.timeAsleep,
          colorFn: (StatsSeries series, _) => charts.ColorUtil.fromDartColor(AppColors.green),
      )
    ];

    return Container(
      height: 500,
      padding: const EdgeInsets.only(left: 0, top: 0, right: 0, bottom: 9.0),
      child: Card(
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.only(left: 0, top: 0, right: 0, bottom: 9.0),
          child: Column(
            children: <Widget>[
              Align(
                alignment: Alignment.topRight,
                child: Text(lastWeekText + " - " + todayText,
                    style: TextStyle(
                      // your text
                        fontSize: 15.0,
                        color: Colors.black)),
              ),
              Padding(padding: EdgeInsets.all(5)),
              Text('Time Asleep',
                  style: TextStyle(
                    // your text
                      fontSize: 26.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black)),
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