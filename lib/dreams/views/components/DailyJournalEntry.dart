import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/dialog/mult_select_dialog.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:units/dreams/utils/Constants.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/components/QualitySelector.dart';

import '../../utils/JournalTag.dart';
import '../../utils/Quality.dart';
import '../../viewmodel/JournalEntryData.dart';

class DailyJournalEntry extends StatefulWidget {
  final JournalEntryData journalEntry;
  final Function onLogClicked;
  final Function onDeleteClicked;

  DailyJournalEntry(this.journalEntry, this.onLogClicked, this.onDeleteClicked());

  @override
  State<DailyJournalEntry> createState()=> _DailyJournalEntryState();
}

class _DailyJournalEntryState extends State<DailyJournalEntry> {
  int maxLines = 5;

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;

  @override
  Widget build(BuildContext context) {
    _titleController = TextEditingController(text: widget.journalEntry.title);
    _descriptionController = TextEditingController(text: widget.journalEntry.description);

    final List<MultiSelectItem> tags = <MultiSelectItem>[];
    // Convert all the values of the JournalTag enum into MultiSelectItem
    for(final JournalTag tag in JournalTag.values) {
      tags.add(
          MultiSelectItem(tag, tag.label)
      );
    }

    List<JournalTag> _selectedTags = widget.journalEntry.tags;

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
            ),
            Padding(padding: EdgeInsets.all(10)),
            Text('Description'),
            Padding(padding: EdgeInsets.all(5)),
            Container(
                height: maxLines * 24,
                child: TextField(
                  controller: _descriptionController,
                  maxLines: maxLines,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                )
            ),
            Padding(padding: EdgeInsets.all(10)),
            Text('Tags'),
            Padding(padding: EdgeInsets.all(5)),
            MultiSelectDialogField(
              initialValue: _selectedTags,
              dialogHeight: 200,
              items: tags,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey), // Matches the outlines of the textfields
              ),
              onConfirm: (values) { _selectedTags = values.cast<JournalTag>(); },
              selectedColor: AppColors.pink,
            ),
            Padding(padding: EdgeInsets.all(10)),
            Row(
              children: [
                PrimaryButton(title: 'Save Journal Entry', onPress: () {
                  widget.journalEntry.title = _titleController.text;
                  widget.journalEntry.description = _descriptionController.text;
                  widget.journalEntry.tags = _selectedTags;
                  widget.onLogClicked();
                }),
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
