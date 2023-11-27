import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/Dream.dart';
import 'package:units/dreams/viewmodel/DreamData.dart';
import 'package:units/dreams/views/DreamDetailsView.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../views/components/CustomWidgets.dart';

class DreamLogPage extends StatefulWidget {
  final Function(DreamData data) onLogClicked;
  final DreamData dreamData;

  DreamLogPage(this.dreamData, this.onLogClicked) : super();

  @override
  _DreamLogState createState() => _DreamLogState();
}

class DreamLogView {
  void updateTitle(String title) {}

  void updateDescription(String description) {}
}

class _DreamLogState extends State<DreamLogPage> implements DreamLogView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: ListView(children: [
          Container(
              margin: const EdgeInsets.all(25.0),
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title
                  Padding(padding: EdgeInsets.all(15)),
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
                    controller: TextEditingController(
                        text: this
                            .widget
                            .dreamData
                            .title), // auto fill if editing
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
                    controller: TextEditingController(
                        text: this
                            .widget
                            .dreamData
                            .description), // auto fill if editing
                  ),

                  // save button
                  Padding(padding: EdgeInsets.all(15)),
                  Center(
                      child: PrimaryButton(
                    title: "Save",
                    onPress: () {
                      widget.onLogClicked(widget.dreamData);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  DreamDetailsPage(new DreamsPresenter(), 1)));
                    },
                  )),
                ],
              ))
        ]));
  }

  @override
  void updateTitle(String title) {
    setState(() {
      widget.dreamData.title = title;
    });
  }

  @override
  void updateDescription(String description) {
    setState(() {
      widget.dreamData.description = description;
    });
  }
}
