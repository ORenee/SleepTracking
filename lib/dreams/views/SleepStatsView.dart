import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../views/dreams_view.dart';
import '../presenter/SleepStatsPresenter.dart';
import '../utils/StatsSeries.dart';
import '../views/viewComponents/StatsChart.dart';

class SleepStatsView extends StatefulWidget {
  final SleepStatsPresenter presenter;

  SleepStatsView(this.presenter, {required Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  _StatsPageState createState() => _StatsPageState();
}

class StatsView{
  void getStatsData(){}
}

class _StatsPageState extends State<SleepStatsView> implements StatsView{

  List<StatsSeries> statsData = [];

  @override
  void getStatsData(){
    statsData = this.widget.presenter.getStatsData();
  }


  var _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    getStatsData();

    return Scaffold(
      body: ListView(
          children: [
          StatsChart(
            data: statsData,
          ),
            Container(
              margin: const EdgeInsets.all(25.0),
              padding: const EdgeInsets.all(15.0),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey)
              ),
              child: Center(
                child: Column(

                  children: <Widget>[
                    Text('Sleep Journal', style: TextStyle( // your text
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)
                    ),
                    SizedBox(height: 30),
                    addDreamButton(), // your button beneath text
                    SizedBox(height: 30),
                    viewJournalButton(), // your button beneath text
                  ],
                ),
                )
              ),
            Container(
                margin: const EdgeInsets.all(25.0),
                padding: const EdgeInsets.all(15.0),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey)
                ),
                child: Center(
                  child: Column(

                    children: <Widget>[
                      Text('Health Information', style: TextStyle( // your text
                          fontSize: 30.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)
                      ),
                      SizedBox(height: 30),
                      viewHealthButton(), // your button beneath text
                    ],
                  ),
                )
            ),
        ]
      )

    );



  }

  ElevatedButton addDreamButton() {
    return ElevatedButton(
      onPressed: getStatsData,
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent.shade700,
          textStyle: TextStyle(color: Colors.white70)
      ),
      child: Text(
        'Add dream',
        style: TextStyle(fontSize: 16.9),
      ),
    );
  }

  ElevatedButton viewJournalButton() {
    return ElevatedButton(
      onPressed: getStatsData,
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent.shade700,
          textStyle: TextStyle(color: Colors.white70)
      ),
      child: Text(
        'View',
        style: TextStyle(fontSize: 16.9),
      ),
    );
  }

  ElevatedButton viewHealthButton() {
    return ElevatedButton(
      onPressed: getStatsData,
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent.shade700,
          textStyle: TextStyle(color: Colors.white70)
      ),
      child: Text(
        'View',
        style: TextStyle(fontSize: 16.9),
      ),
    );
  }

  _fieldFocusChange(BuildContext context, FocusNode currentFocus, FocusNode nextFocus) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }


}
