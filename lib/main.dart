import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/SleepLogPresenter.dart';

import 'dreams/views/SleepLogView.dart';
import 'dreams/views/dreams_component.dart';
import 'dreams/views/SleepStatsView.dart';
import 'dreams/presenter/dreams_presenter.dart';
import 'dreams/presenter/SleepStatsPresenter.dart';
import 'package:firebase_core/firebase_core.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    Firebase.initializeApp();
    return MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text("Sweet Dreams"),
          ),
          body: Center(
            child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                  child: Text("Sweet Dreams!",style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent), textScaleFactor: 3,)
                  ,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      primary: Colors.blueAccent
                  ),
                  child: Text('Begin'),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                      //return SleepLogPage(new SleepLogPresenter());
                      return SleepStatsScreen();
                    }));
                  },
                )
              ],
            )
          ),
        )
      )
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

class SleepStatsScreen extends StatefulWidget {
  @override
  _SleepStatsScreen createState() => _SleepStatsScreen();
}

class _SleepStatsScreen extends State<SleepStatsScreen> {
  @override
  Widget build(BuildContext context) {
    return new SleepStatsPage(new SleepStatsPresenter(), title: 'Sleep Stats', key: Key("UNITS"),);
  }
}
