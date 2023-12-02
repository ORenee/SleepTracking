import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/Constants.dart';
import '../viewmodel/JournalEntryData.dart';
import 'components/DailyJournalEntry.dart';
import 'components/Navigation.dart';

class DailyJournalLogView {
  void updateTitle(JournalEntryData entry, String newTitle) {}

  void updateDescription(JournalEntryData entry, String newDescription) {}

  void createNewJournalEntry() {}

  void deleteJournalEntry(JournalEntryData entry) {}
}

class DailyJournalLogPage extends StatefulWidget {
  final Function(JournalEntryData data) onLogClicked;
  //final Function(JournalEntryData deletedEntry) onDeleteClicked;
  final List<JournalEntryData> journalEntries;

  DailyJournalLogPage(this.journalEntries, this.onLogClicked);

  @override
  _DailyJournalLogPageState createState() => _DailyJournalLogPageState();
}

class _DailyJournalLogPageState extends State<DailyJournalLogPage> implements DailyJournalLogView {
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones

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
                      (title) { updateTitle(entry, title); },
                      (description) { updateDescription(entry, description); },
                      () { widget.onLogClicked(entry); },
                      () { deleteJournalEntry(entry); }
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
  void updateTitle(JournalEntryData entry, String newTitle) {
    setState(() {
      entry.title = newTitle;
    });
  }

  @override
  void updateDescription(JournalEntryData entry, String newDescription) {
    setState(() {
      entry.description = newDescription;
    });
  }

  @override
  void createNewJournalEntry() {
    setState(() {
      widget.journalEntries.add(JournalEntryData.empty());
    });
  }

  @override
  void deleteJournalEntry(JournalEntryData entry) {
    setState(() {
      widget.journalEntries.remove(entry);
    });
  }
}
