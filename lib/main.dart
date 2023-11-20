import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/AlarmPresenter.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/views/AlarmComponent.dart';
import 'package:units/dreams/views/DailyJournalLogView.dart';
import 'package:units/dreams/views/DailyLogView.dart';
import 'package:units/dreams/views/HealthLogView.dart';
import 'package:units/dreams/views/SleepLogView.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/calendar_view.dart';
import 'package:units/dreams/views/schedule_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dreams/views/components/Navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
        home: DailyLogPage(DailyLogPresenter(), DateTime(2023, 11, 20), "katie sjobeck")
    );
  }
}
