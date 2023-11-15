import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/AlarmPresenter.dart';
import 'package:units/dreams/presenter/SleepLogPresenter.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/views/AlarmComponent.dart';
import 'package:units/dreams/views/SleepLogView.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/calendar_view.dart';
import 'package:units/dreams/views/schedule_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dreams/views/dreams_component.dart';
import 'dreams/presenter/dreams_presenter.dart';
import 'dreams/views/components/Navigation.dart';
import 'package:units/dreams/views/components/Constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
        home: SchedulePage()
    );
  }


}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreen createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return new HomePage(
      new BasicPresenter(), title: 'Sweet Dreams', key: Key("UNITS"),);
  }
}