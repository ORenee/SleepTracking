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

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
                            return SleepLogPage(new SleepLogPresenter());
                            // return SleepStatsPage(new SleepStatsPresenter(), key: key, title: "Sleep Stats Page",);
                            // return SchedulePage();
                            // return AlarmHomePage(AlarmPresenter(), key: key, title: "Alarm Page");
                            // return Calendar(key: key);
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
