import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DreamsPresenter.dart';
import 'package:units/dreams/viewmodel/Dream.dart';
import 'package:units/dreams/views/DreamDetailsView.dart';
import 'package:units/dreams/views/DreamsView.dart';
import 'package:units/dreams/views/components/Constants.dart';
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
    if(this.widget.id != 0){
      dream = await this.widget.presenter.getDream(this.widget.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: navBar("Add Dream", context),
        endDrawer: hamburgerMenu(context),
        backgroundColor: AppColors.white,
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
                                    // if this is an add dream, go back to viewing all dreams.
                                    // If this is an edit dream, go back to view the dream
                                    if(this.widget.id == 0){
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => DreamsPage(this.widget.presenter)));
                                    }
                                    else{
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => DreamDetailsPage(this.widget.presenter, 1)));
                                    }
                                  },
                                  icon: Icon(Icons.close),
                                iconSize: 20,
                                color: AppColors.darkPink,
                                tooltip: "Stop editing",
                              ),
                            ],
                          ),

                          // title
                          Padding(padding: EdgeInsets.all(15)),
                          Text("Title",
                            style: TextStyle(fontSize: 20, color: AppColors.green),
                          ),
                          Padding(padding: EdgeInsets.all(5)),
                          TextField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Enter a title',
                            ),
                            controller: TextEditingController(text: dream.getTitle()), // auto fill if editing
                          ),

                          // description
                          Padding(padding: EdgeInsets.all(15)),
                          Text("Description",
                            style: TextStyle(fontSize: 20, color: AppColors.green),
                          ),
                          Padding(padding: EdgeInsets.all(5)),
                          TextField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Describe your dream',
                            ),
                            maxLines: null,
                            controller: TextEditingController(text: dream.getDescription()), // auto fill if editing
                          ),

                          // save button
                          Padding(padding: EdgeInsets.all(15)),
                          Center(
                           child: PrimaryButton(
                              title: "Save",
                              onPress: () {
                                //TODO: add database save
                                Navigator.push(context, MaterialPageRoute(builder: (context) => DreamDetailsPage(this.widget.presenter, 1)));
                              },
                          )),

                        ],
                  )
                );
              }),
        ]));
  }
}
