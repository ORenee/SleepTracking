import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/DreamListItem.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import 'package:firebase_auth/firebase_auth.dart';


import '../presenter/DailyLogPresenter.dart';
import 'DailyLogView.dart';

class DreamDetailsPage extends StatefulWidget {
  final DreamsPresenterBase presenter;
  final DateTime id;

  DreamDetailsPage(this.presenter, this.id) : super();

  @override
  _DreamDetailsState createState() => _DreamDetailsState();
}

class DreamDetailsView {
  Future<void> getDream() async {}
}

class _DreamDetailsState extends State<DreamDetailsPage> implements DreamDetailsView {
  DreamListItem dream = DreamListItem.empty();

  final _auth = FirebaseAuth.instance;
  dynamic user;
  late String userEmail;

  void getCurrentUserEmail() async {
    user = _auth.currentUser!;
    userEmail = user.email;
  }

  @override
  Future<void> getDream() async {
    getCurrentUserEmail();
    dream = await this.widget.presenter.getDream(userEmail, this.widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("View Dream", context, 
            onPress: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DreamsPage(this.widget.presenter)));
            }
        ),
        endDrawer: hamburgerMenu(context),
        backgroundColor: AppColors.white,
        body: ListView(children: [
          FutureBuilder(
              future: getDream(), // get dream from database
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  print("Error with getting dream " +
                      this.widget.id.toString() +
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
                                DateFormat(DateFormat.MONTH_WEEKDAY_DAY).format(dream.date),
                                style: TextStyle(fontSize: 20),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  getCurrentUserEmail();
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => DailyLogPage(DailyLogPresenter(), dream.date, userEmail, 3)));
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
                          Text(dream.title,
                            style: TextStyle(fontSize: 17),
                          ),

                          // description
                          Padding(padding: EdgeInsets.all(15)),
                          Text("Description",
                            style: TextStyle(fontSize: 20, color: AppColors.green),
                          ),
                          Padding(padding: EdgeInsets.all(5)),
                          Text(dream.description,
                            style: TextStyle(fontSize: 17),
                          ),

                        ]));
              }),
        ]));
  }
}
