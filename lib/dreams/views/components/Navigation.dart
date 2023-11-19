
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/SleepLogPresenter.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/views/SleepLogView.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/calendar_view.dart';
import 'package:units/dreams/views/schedule_view.dart';
import 'package:units/dreams/views/components/Constants.dart';

// Can specify a specific page to navigate back to.
// If a page is not specified, it just goes back to the last page you visited
AppBar navBar(String title, BuildContext context, { Function? onPress }) {
  return AppBar( // top bar
    backgroundColor: AppColors.darkGreen,
    title: Text(title),
    leading: IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        if(onPress == null){
          Navigator.of(context).pop();
        }
        else{
          onPress();
        }
      },
    )
  );
}


Drawer hamburgerMenu(BuildContext context) {
  return Drawer( // hamburger menu
    child: ListView(
      children: [
        ListTile( // home page link
          leading: Icon(
            Icons.home,
          ),
          title: const Text('Home'),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return SchedulePage(); // Edit this return statement to change what page it goes to
            }));
          },
        ),
        ListTile( // calendar page link
          leading: Icon(
            Icons.calendar_month,
          ),
          title: const Text('Calendar'),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return Calendar();
            }));
          },
        ),
        ListTile( // statistics page link
          leading: Icon(
            Icons.bar_chart,
          ),
          title: const Text('Statistics'),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return SleepStatsPage(new SleepStatsPresenter());
              // return AlarmHomePage(AlarmPresenter());
            }));
          },
        ),
        ListTile( // statistics page link
          leading: Icon(
            Icons.bed_rounded,
          ),
          title: const Text('Enter Sleep Data'),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return SleepLogPage(new SleepLogPresenter());
            }));
          },
        ),
      ],
    ),
  );
}