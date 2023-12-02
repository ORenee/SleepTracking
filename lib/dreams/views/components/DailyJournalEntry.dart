import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/dialog/mult_select_dialog.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:units/dreams/utils/Constants.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/components/QualitySelector.dart';

import '../../utils/Quality.dart';
import '../../viewmodel/JournalEntryData.dart';

class DailyJournalEntry extends StatefulWidget {
  final JournalEntryData journalEntry;
  final Function(String) onChangeTitle;
  final Function(String) onChangeDescription;
  final Function onLogClicked;
  final Function onDeleteClicked;

  DailyJournalEntry(this.journalEntry, this.onChangeTitle, this.onChangeDescription, this.onLogClicked, this.onDeleteClicked());

  @override
  State<DailyJournalEntry> createState()=> _DailyJournalEntryState();
}

class _DailyJournalEntryState extends State<DailyJournalEntry> {
  int maxLines = 5;

  @override
  Widget build(BuildContext context) {
    TextEditingController _titleController = TextEditingController(text: widget.journalEntry.title);
    TextEditingController _descriptionController = TextEditingController(text: widget.journalEntry.description);

    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, bottom: 10, top: 10),
      child: Container (
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.green, width: 2),
          color: AppColors.white
        ),
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Title'),
            Padding(padding: EdgeInsets.all(5)),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
              controller: _titleController,
              onChanged: (value) { widget.onChangeTitle(value); },
            ),
            Padding(padding: EdgeInsets.all(10)),
            Text('Description'),
            Padding(padding: EdgeInsets.all(5)),
            Container(
                height: maxLines * 24,
                child: TextField(
                  maxLines: maxLines,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  controller: _descriptionController,
                  onChanged: (value) { widget.onChangeDescription(value); },
                )
            ),
            Padding(padding: EdgeInsets.all(10)),
            Text('Tags'),
            Padding(padding: EdgeInsets.all(5)),
            MultiSelectDialogField(
              dialogHeight: 100,
              // TODO: add more tags and put them in a better place
              items: <MultiSelectItem> [MultiSelectItem('H', 'Health'), MultiSelectItem('F', 'Family')],
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey), // Matches the outlines of the textfields
              ),
              onConfirm: (values) {  },
            ),
            Padding(padding: EdgeInsets.all(10)),
            Row(
              children: [
                PrimaryButton(title: 'Save Journal Entry', onPress: () { widget.onLogClicked(); }),
                Padding(padding: EdgeInsets.all(10)),
                PrimaryButton(title: 'Delete', onPress: () { widget.onDeleteClicked(); }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
