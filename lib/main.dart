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

    return MaterialApp(
        home: Builder(
            builder: (context) => Scaffold(
              appBar: AppBar( // top bar
                title: Text("SleepyR"),
              ),
              endDrawer: Drawer( // hamburger menu
                child: ListView(
                  children: [
                    ListTile( // home page link
                      leading: Icon(
                        Icons.home,
                      ),
                      title: const Text('Home'),
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                          //return SleepLogPage(new SleepLogPresenter());
                          // return SleepStatsPage(new SleepStatsPresenter(), key: key, title: "Sleep Stats Page",);
                          return SchedulePage();
                          // return AlarmHomePage(AlarmPresenter(), key: key, title: "Alarm Page");
                          // return Calendar(key: key);
                        }));
                      },
                    ),
                    ListTile( // calendar page link
                      leading: Icon(
                        Icons.calendar_month,
                      ),
                      title: const Text('Calendar'),
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                          //return SleepLogPage(new SleepLogPresenter());
                          // return SleepStatsPage(new SleepStatsPresenter(), key: key, title: "Sleep Stats Page",);
                          //return SchedulePage();
                          // return AlarmHomePage(AlarmPresenter(), key: key, title: "Alarm Page");
                          return Calendar(key: key);
                        }));
                      },
                    ),
                    ListTile( // statistics page link
                      leading: Icon(
                        Icons.bar_chart,
                      ),
                      title: const Text('Statistics'),
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                          //return SleepLogPage(new SleepLogPresenter());
                          return SleepStatsPage(new SleepStatsPresenter(), key: key, title: "Sleep Stats Page",);
                          //return SchedulePage();
                          // return AlarmHomePage(AlarmPresenter(), key: key, title: "Alarm Page");
                          //return Calendar(key: key);
                        }));
                      },
                    ),
                  ],
                ),
              ),
              body: SchedulePage()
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