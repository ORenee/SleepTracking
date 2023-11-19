import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/Dream.dart';
import 'package:units/dreams/views/AddDreamView.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
import '../utils/StatsSeries.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../views/components/CustomWidgets.dart';

class DreamDetailsPage extends StatefulWidget {
  final DreamsPresenterBase presenter;
  final id;

  DreamDetailsPage(this.presenter, this.id) : super();

  @override
  _DreamDetailsState createState() => _DreamDetailsState();
}

class DreamDetailsView {
  Future<void> getDream() async {}
}

class _DreamDetailsState extends State<DreamDetailsPage> implements DreamDetailsView {
  Dream dream = Dream(DateTime.now(), "", "");

  @override
  Future<void> getDream() async {
    dream = await this.widget.presenter.getDream(this.widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("View Dream", context),
        endDrawer: hamburgerMenu(context),
        backgroundColor: AppColors.white,
        body: ListView(children: [
          FutureBuilder(
              future: getDream(), // get dream from database
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  print("Error with getting dream " +
                      this.widget.id +
                      " from database");
                }
                return Container(
                    margin: const EdgeInsets.all(25.0),
                    color: AppColors.white,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // date
                          Row(
                            children: [
                              Text(
                                dream.getDateFormattedLong(),
                                style: TextStyle(fontSize: 20),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => AddDreamsPage(this.widget.presenter, 1)));
                                },
                                icon: Icon(Icons.edit),
                                iconSize: 20,
                                color: AppColors.darkPink,
                                tooltip: "Edit dream",
                              ),
                            ],
                          ),

                          // title
                          Padding(padding: EdgeInsets.all(15)),
                          Text("Title",
                            style: TextStyle(fontSize: 20, color: AppColors.green),
                          ),
                          Padding(padding: EdgeInsets.all(5)),
                          Text(dream.getTitle(),
                            style: TextStyle(fontSize: 17),
                          ),

                          // description
                          Padding(padding: EdgeInsets.all(15)),
                          Text("Description",
                            style: TextStyle(fontSize: 20, color: AppColors.green),
                          ),
                          Padding(padding: EdgeInsets.all(5)),
                          Text(dream.getDescription(),
                            style: TextStyle(fontSize: 17),
                          ),

                        ]));
              }),
        ]));
  }
}
