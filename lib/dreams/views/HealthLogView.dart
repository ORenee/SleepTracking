import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'components/CustomWidgets.dart';
import 'components/Navigation.dart';

class HealthLogView {
  // TODO
}

class HealthLogPage extends StatefulWidget {
  //final EatingHabitsPresenter presenter;

  HealthLogPage();

  @override
  _HealthLogPageState createState() => _HealthLogPageState();
}

class _HealthLogPageState extends State<HealthLogPage> implements HealthLogView {
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones
  DateTime date = DateTime.now();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat("EEEE MMMM d, y").format(date),
                style: TextStyle(fontSize: 20),
              ),
              Padding(padding: EdgeInsets.all(15)),
              Text('Calories Consumed'),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  suffixIcon: Padding( //suffixIcon, this way it don't disappear when the TextField is unfocused
                    padding: EdgeInsets.only(top: 10, left: 5), //padding to put closer to the line
                    child: Text(
                      'calories',
                    ),
                  ),
                ),
              ),
              Padding(padding: EdgeInsets.all(20)),
              Text('Caffeine Consumed'),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  suffixIcon: Padding(      //suffixIcon, this way it don't disappear when the TextField is unfocused
                    padding: EdgeInsets.only(top: 10, left: 5), //padding to put closer to the line
                    child: Text(
                      'mg',
                    ),
                  ),
                ),
              ),
              Padding(padding: EdgeInsets.all(20)),
              Text('Sugar Consumed'),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  suffixIcon: Padding(      //suffixIcon, this way it don't disappear when the TextField is unfocused
                    padding: EdgeInsets.only(top: 10, left: 5), //padding to put closer to the line
                    child: Text(
                      'grams',
                    ),
                  ),
                ),
              ),
              Padding(padding: EdgeInsets.all(20)),
              Text('Time Exercised'),
              Row(
                children: [
                  Expanded (
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        suffixIcon: Padding(      //suffixIcon, this way it don't disappear when the TextField is unfocused
                          padding: EdgeInsets.only(top: 10, left: 5), //padding to put closer to the line
                          child: Text(
                            'hours',
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.all(10)),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        suffixIcon: Padding(      //suffixIcon, this way it don't disappear when the TextField is unfocused
                          padding: EdgeInsets.only(top: 10, left: 5), //padding to put closer to the line
                          child: Text(
                            'minutes',
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
              Padding(padding: EdgeInsets.all(20)),
              PrimaryButton(
                title: "Log Health Data",
                onPress: () {
                  // TODO
                },
              ),
            ]
          ),
        ),
      ),
    );
  }
}