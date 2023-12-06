import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/DreamData.dart';
import 'package:units/dreams/views/DreamDetailsView.dart';
import '../utils/Constants.dart';
import '../views/components/CustomWidgets.dart';

class DreamLogPage extends StatefulWidget {
  final Function(DreamData data) onLogClicked;
  final DreamData dreamData;

  DreamLogPage(this.dreamData, this.onLogClicked) : super();

  @override
  _DreamLogState createState() => _DreamLogState();
}

class DreamLogView {
}

class _DreamLogState extends State<DreamLogPage> implements DreamLogView {

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;

  @override
  Widget build(BuildContext context) {
    _titleController = TextEditingController(text: widget.dreamData.title);
    _titleController.selection = TextSelection.fromPosition(TextPosition(offset: _titleController.text.length));
    _descriptionController = TextEditingController(text: widget.dreamData.description);
    _descriptionController.selection = TextSelection.fromPosition(TextPosition(offset: _descriptionController.text.length));

    return Container(
      margin: const EdgeInsets.all(20.0),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.green, width: 2),
          color: AppColors.white
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Title",
            style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
          ),
          Padding(padding: EdgeInsets.all(5)),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter a title',
            ),
            controller: _titleController
          ),

          // description
          Padding(padding: EdgeInsets.all(15)),
          Text(
            "Description",
            style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
          ),
          Padding(padding: EdgeInsets.all(5)),
          Expanded(
            child: TextField(
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Describe your dream'
              ),
              maxLines: null,
              keyboardType: TextInputType.multiline,
              controller: _descriptionController
            ),
          ),
          // save button
          Padding(padding: EdgeInsets.all(15)),
          PrimaryButton(
            title: "Save Dream",
            onPress: () {
              widget.dreamData.title = _titleController.text;
              widget.dreamData.description = _descriptionController.text;
              widget.onLogClicked(widget.dreamData);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          DreamDetailsPage(new DreamsPresenter(), DateTime.now())));
            },
          ),
        ],
      )
    );
  }
}
