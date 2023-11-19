
import 'package:flutter/material.dart';
import 'package:units/dreams/viewmodel/Database.dart';
import 'package:units/dreams/viewmodel/Dream.dart';

import '../utils/StatsSeries.dart';

class DreamsPresenterBase {
  Future<List<Dream>> getDreams() async { return <Dream>[];}
  Future<Dream> getDream(int id) async {return Dream(DateTime.now(), "", "");}
}

class DreamsPresenter implements DreamsPresenterBase{
  Database database = Database();


  @override
  Future<List<Dream>> getDreams() async {
    final data = await database.getSleepData("katie sjobeck");
    List<StatsSeries> series = <StatsSeries>[];
    StatsSeries currentSeries;
    data.forEach((element){
      currentSeries = StatsSeries(date: element.getDate(),
          timeAsleep: element.getTimeAsleep().inHours);
      series.add(currentSeries);
    });

    final dreams = <Dream>[];
    dreams.add(Dream(DateTime(2023, 11, 5), "Spooky", "This is the description of the dream."));
    dreams.add(Dream(DateTime(2023, 11, 5), "Lorum Ipsum Lorum Ipsum Lorum Ipsum", "This is the description of the dream."));

    return dreams;
  }

  Future<Dream> getDream(int id) async {
    return Dream(DateTime(2023, 11, 5), "Spooky", "This is the description of the dream.");
  }
}
