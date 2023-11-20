import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'components/DailyJournalEntry.dart';
import 'components/Navigation.dart';

class DailyJournalLogView {
  // TODO
}

class DailyJournalLogPage extends StatefulWidget {
  DailyJournalLogPage();

  @override
  _DailyJournalLogPageState createState() => _DailyJournalLogPageState();
}

class _DailyJournalLogPageState extends State<DailyJournalLogPage> implements DailyJournalLogView {
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DailyJournalEntry(),
                Padding(padding: EdgeInsets.all(20)),
                DailyJournalEntry()
              ]
            ),
          ),
      )
    );
  }
}
