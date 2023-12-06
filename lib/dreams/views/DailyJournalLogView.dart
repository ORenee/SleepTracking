import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/Constants.dart';
import '../utils/JournalTag.dart';
import '../viewmodel/JournalEntryData.dart';
import 'components/DailyJournalEntry.dart';
import 'components/Navigation.dart';

class DailyJournalLogView {
  void createNewJournalEntry() {}
  void deleteJournalEntry(JournalEntryData entry) {}
}

class DailyJournalLogPage extends StatefulWidget {
  final Function(JournalEntryData data) onLogClicked;
  final Function(JournalEntryData deletedEntry) onDeleteClicked;
  final List<JournalEntryData> journalEntries;

  DailyJournalLogPage(this.journalEntries, this.onLogClicked, this.onDeleteClicked);

  @override
  _DailyJournalLogPageState createState() => _DailyJournalLogPageState();
}

class _DailyJournalLogPageState extends State<DailyJournalLogPage> implements DailyJournalLogView {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if(widget.journalEntries.isEmpty)
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColors.green, width: 2),
                            color: AppColors.white
                        ),
                        padding: EdgeInsets.all(15),
                        child: Text("No Journal Entries", style: TextStyle(fontSize: 18),),
                      ),
                    )
                  else for(JournalEntryData entry in widget.journalEntries)
                    DailyJournalEntry(
                      entry,
                      () { widget.onLogClicked(entry); },
                      () {
                        // Removes entry from the database (if it exists)
                        widget.onDeleteClicked(entry);
                        // Removes entry from the UI
                        deleteJournalEntry(entry);
                      }
                    )
                ]
              ),
          ),
            Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton(
                onPressed: (){ createNewJournalEntry(); },
                foregroundColor: AppColors.white,
                backgroundColor: AppColors.green,
                child: Center(child: Icon(Icons.edit_note, size: 30,)),
              ),
            )
          ]
        ),
      ),
    );
  }

  @override
  void createNewJournalEntry() {
    setState(() {
      widget.journalEntries.add(JournalEntryData.empty(widget.journalEntries.length));
    });
  }

  @override
  void deleteJournalEntry(JournalEntryData entry) {
    setState(() {
      widget.journalEntries.remove(entry);
    });
  }
}
