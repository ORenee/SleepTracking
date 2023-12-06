import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:units/dreams/views/DailyLogView.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/components/Navigation.dart';

import '../presenter/DailyLogPresenter.dart';
import '../utils/Constants.dart';
import '../viewmodel/DailyLogData.dart';
import '../viewmodel/JournalEntryData.dart';

class DailySummaryPage extends StatefulWidget {
  final DailyLogPresenter presenter;
  final DateTime date;
  final String username;

  DailySummaryPage(this.presenter, this.date, this.username);

  @override
  _DailySummaryPageState createState() => _DailySummaryPageState();
}

class _DailySummaryPageState extends State<DailySummaryPage> {
  DailyLogData log = DailyLogData.empty();

  Future<void> getDailyLogData() async {
    log = await widget.presenter.getDailyLog(widget.date, widget.username);
  }

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: navBar("Daily Summary", context),
      endDrawer: hamburgerMenu(context),
      backgroundColor: AppColors.lightPink,
      body: FutureBuilder(
        future: getDailyLogData(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            print("Error with getting sleep data from database");
          }
          return SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.green, width: 2),
                  color: AppColors.white
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        onPressed: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                            return DailySummaryPage(widget.presenter, widget.date.subtract(Duration(days: 1)), widget.username);
                          }));
                        },
                        icon: Icon(Icons.arrow_back_outlined),
                      ),
                      Text(
                        DateFormat("EEEE MMMM d, y").format(widget.date),
                        style: TextStyle(fontSize: 16),
                      ),
                      IconButton(
                          onPressed: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                              return DailySummaryPage(widget.presenter, widget.date.add(Duration(days: 1)), widget.username);
                            }));
                          },
                          icon: Icon(Icons.arrow_forward_outlined),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.all(5)),
                      Text(
                        'Sleep Data',
                        style: TextStyle(fontSize: 25, color: AppColors.darkGreen, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => DailyLogPage(widget.presenter, widget.date, widget.username, 1)));
                        },
                        icon: Icon(Icons.edit),
                        iconSize: 25,
                        color: AppColors.darkPink,
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(2)),
                  Table(
                    border: TableBorder.all(color: Colors.black),
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    children: [
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.pink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Bed Time', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(log.sleepData.bedTime.format(context), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.lightPink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Awake Time', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(log.sleepData.wakeUpTime.format(context), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.pink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Total Time Asleep', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(
                              log.sleepData.timeAsleep.inHours.toString() + " hours, " + (log.sleepData.timeAsleep.inMinutes % 60).toString() + " minutes",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16)
                            )
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.lightPink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Had a Dream', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(log.sleepData.hadDream.toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.pink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Had a Nightmare', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(log.sleepData.hadNightmare.toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.lightPink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Sleep Quality', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(log.sleepData.sleepQuality.name, textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.pink),
                        children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                              child: Text('Times Woken Up', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                              padding: EdgeInsets.all(3),
                              child: Text(log.sleepData.timesWokenUp.toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(15)),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.all(5)),
                      Text(
                        'Health Data',
                        style: TextStyle(fontSize: 25, color: AppColors.darkGreen, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => DailyLogPage(widget.presenter, widget.date, widget.username, 2)));
                        },
                        icon: Icon(Icons.edit),
                        iconSize: 25,
                        color: AppColors.darkPink,
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(2)),
                  Table(
                    border: TableBorder.all(color: Colors.black),
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    children: [
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.pink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Calories Consumed', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(log.healthData.calories.toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.lightPink),
                        children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                              child: Text('Caffeine Consumed', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                              padding: EdgeInsets.all(3),
                              child: Text(log.healthData.caffeine.toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.pink),
                        children: [
                          Padding(
                              padding: EdgeInsets.all(3),
                              child: Text('Sugar Consumed', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                              padding: EdgeInsets.all(3),
                              child: Text(log.healthData.sugar.toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 16))
                          ),
                        ],
                      ),
                      TableRow(
                        decoration: BoxDecoration(color: AppColors.lightPink),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text('Time Exercised', textAlign: TextAlign.center, style: TextStyle(fontSize: 16),)
                          ),
                          Padding(
                            padding: EdgeInsets.all(3),
                            child: Text(
                              log.healthData.hoursExercised.toString() + " hours, " + log.healthData.minutesExercised.toString() + " minutes",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16)
                            )
                          ),
                        ],
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(15)),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.all(5)),
                      Text(
                        'Journal Entries',
                        style: TextStyle(fontSize: 25, color: AppColors.darkGreen, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => DailyLogPage(widget.presenter, widget.date, widget.username, 0)));
                        },
                        icon: Icon(Icons.edit),
                        iconSize: 25,
                        color: AppColors.darkPink,
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(2)),
                  if(log.journalEntries.isEmpty) Text("No Journal Entries", style: TextStyle(fontSize: 16))
                  else for(JournalEntryData entry in log.journalEntries)
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.darkPink, width: 2),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Flexible(child: Text("Title: " + entry.title, style: TextStyle(fontSize: 20, color: AppColors.green), textAlign: TextAlign.start,)),
                            ]
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Text("Tags:", style: TextStyle(fontSize: 16), textAlign: TextAlign.start,),
                                MultiSelectChipDisplay(
                                  items: entry.tags.map((tag) => MultiSelectItem(tag, tag.label)).toList(),
                                  chipColor: AppColors.lightPink,
                                  textStyle: TextStyle(color: AppColors.darkPink)
                                ),
                              ]
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Flexible(child: Text("Description: " + entry.description, style: TextStyle(fontSize: 16), textAlign: TextAlign.start,)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  Padding(padding: EdgeInsets.all(15)),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.all(5)),
                      Text(
                        'Dream',
                        style: TextStyle(fontSize: 25, color: AppColors.darkGreen, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => DailyLogPage(widget.presenter, widget.date, widget.username, 3)));
                        },
                        icon: Icon(Icons.edit),
                        iconSize: 25,
                        color: AppColors.darkPink,
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(2)),
                  Text(
                    "Title",
                    style: TextStyle(fontSize: 20, color: AppColors.green),
                    textAlign: TextAlign.start,
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Text(log.dreamData.title, style: TextStyle(fontSize: 16),),

                  // description
                  Padding(padding: EdgeInsets.all(5)),
                  Text("Description",
                    style: TextStyle(fontSize: 20, color: AppColors.green),
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Text(log.dreamData.description,
                    style: TextStyle(fontSize: 17),
                  ),
                ],
              ),
            ),
          );
        }
      ),
    );
  }
}
