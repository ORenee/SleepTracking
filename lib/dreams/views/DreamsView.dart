import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/Dream.dart';
import 'package:units/dreams/views/DreamDetailsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../presenter/DailyLogPresenter.dart';
import '../viewmodel/DailyLogData.dart';
import '../views/components/CustomWidgets.dart';
import 'DailyLogView.dart';

class DreamsPage extends StatefulWidget {
  final DreamsPresenterBase presenter;

  DreamsPage(this.presenter) : super();

  @override
  _DreamsState createState() => _DreamsState();
}

class DreamsView {
  Future<void> getDreams() async {}
}

class _DreamsState extends State<DreamsPage> implements DreamsView {
  List<DailyLogData> dailyLogs = <DailyLogData>[];

  @override
  Future<void> getDreams() async {
    dailyLogs = await this.widget.presenter.getDreams("katie sjobeck");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("Dreams", context),
        endDrawer: hamburgerMenu(context),
        backgroundColor: AppColors.lightPink,
        body: ListView(children: [
          Container(
              margin: const EdgeInsets.only(top: 25),
              child: Align(
                  alignment: Alignment.center,
                  child: PrimaryButton(
                    onPress: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  DailyLogPage(DailyLogPresenter(), DateTime.now(), "katie sjobeck", 3)));
                    },
                    title: "Add dream",
                  ))),
          FutureBuilder(
              future: getDreams(), // populate dreams from database
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  print("Error in dreamsview");
                }
                return Container(
                    margin: const EdgeInsets.all(25.0),
                    child: Column(
                        children: // for each element in dreams, create a button card
                          dailyLogs.map<Widget>(
                                (log) =>
                                    Container(
                                        margin: EdgeInsets.only(
                                            left: 0,
                                            top: 10,
                                            right: 0,
                                            bottom: 10
                                        ),
                                        child: TextButton(
                                            style: ButtonStyle(
                                              backgroundColor:
                                                  MaterialStateProperty.all(
                                                      AppColors.white),
                                              padding: MaterialStateProperty
                                                  .all<EdgeInsets>(
                                                      EdgeInsets.only(
                                                          left: 15,
                                                          top: 30,
                                                          right: 15,
                                                          bottom: 30)
                                              ),
                                            ),
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          DreamDetailsPage(
                                                              new DreamsPresenter(), DateTime.now())));
                                            },
                                            child: Row(
                                              children: [
                                                Text(
                                                  DateFormat("M/d").format(log.date),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      fontSize: 20,
                                                      color: AppColors.green),
                                                ),
                                                Spacer(), // makes it so there is the maximum amount of space between the elements as possible
                                                Container(
                                                    width: 250,
                                                    child: Expanded(
                                                        child: Text(
                                                      log.dreamData.title,
                                                      textAlign: TextAlign.end,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize: 25,
                                                        color:
                                                            AppColors.darkGreen,
                                                      ),
                                                    ))),
                                              ],
                                            ))))
                            .toList()));
              }),

        ]));
  }
}
