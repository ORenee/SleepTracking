import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/Dream.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
import '../utils/StatsSeries.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../views/components/CustomWidgets.dart';

class AddDreamsPage extends StatefulWidget {
  final DreamsPresenterBase presenter;
  final id;

  AddDreamsPage(this.presenter, this.id) : super();

  @override
  _AddDreamsState createState() => _AddDreamsState();
}

class AddDreamsView {
  Future<void> getDream() async {}
}

class _AddDreamsState extends State<AddDreamsPage> implements AddDreamsView {
  Dream dream = Dream(DateTime.now(), "", "");

  @override
  Future<void> getDream() async {
    dream = await this.widget.presenter.getDream();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("Add Dream"),
        endDrawer: hamburgerMenu(context),
        backgroundColor: AppColors.lightPink,
        body: ListView(children: [

          FutureBuilder(
              future: getDream(), // get dream from database
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  print("Error with getting dream " + this.widget.id + " from database");
                }
                return Container(
                    margin: const EdgeInsets.all(25.0),
                    color: AppColors.white,
                    child: Column(
                      children:[ Text(dream.title)
                        ])
                );
              }),

        ]));
  }
}
