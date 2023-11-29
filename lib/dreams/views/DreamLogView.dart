import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/DreamData.dart';
import 'package:units/dreams/views/DreamDetailsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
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
    _descriptionController = TextEditingController(text: widget.dreamData.description);

    return Scaffold(
        backgroundColor: AppColors.white,
        body: ListView(children: [
          Container(
              margin: const EdgeInsets.all(25.0),
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text("Dreams",
                      style: TextStyle(fontSize: 25, color: AppColors.black),
                    ),
                  ),
                  // title
                  Padding(padding: EdgeInsets.only(left: 15, right: 15, top: 15)),
                  Text(
                    "Title",
                    style: TextStyle(fontSize: 20, color: AppColors.green),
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
                    style: TextStyle(fontSize: 20, color: AppColors.green),
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Describe your dream',
                    ),
                    maxLines: null,
                    controller: _descriptionController
                  ),

                  // save button
                  Padding(padding: EdgeInsets.all(15)),
                  Center(
                      child: PrimaryButton(
                    title: "Save",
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
                  )),
                ],
              ))
        ]));
  }
}
