import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'components/CustomWidgets.dart';
import 'components/Navigation.dart';

class EatingHabitsLogView {

}

class EatingHabitsLogPage extends StatefulWidget {
  //final EatingHabitsPresenter presenter;

  EatingHabitsLogPage();

  @override
  _EatingHabitsLogPageState createState() => _EatingHabitsLogPageState();
}

class _EatingHabitsLogPageState extends State<EatingHabitsLogPage> implements EatingHabitsLogView {
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones
  DateTime date = DateTime.now();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navBar("Sleep Log"),
      endDrawer: hamburgerMenu(context),
      body: Center(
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
                title: "Log Eating Habits",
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