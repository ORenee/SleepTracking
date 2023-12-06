
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/viewmodel/JournalEntryData.dart';
import 'package:units/dreams/views/DailyLogView.dart';
import 'package:units/dreams/views/DailySummaryView.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/calendar_view.dart';
import 'package:units/dreams/views/components/DailyJournalEntry.dart';
import 'package:units/dreams/views/schedule_view.dart';
import '../../utils/Constants.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Can specify a specific page to navigate back to using onPress.
// If a page is not specified, it just goes back to the last page you visited
// tabBar is required for the tabs in the enter sleep data pages
AppBar navBar(String title, BuildContext context, { Function? onPress,  PreferredSizeWidget? tabBar}) {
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
    ),
    bottom: tabBar,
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
          title: const Text('View Sleep Data'),
          onTap: () {

            final _auth = FirebaseAuth.instance;
            dynamic user;
            late String userEmail;

            void getCurrentUserEmail() async {
              user = _auth.currentUser!;
              userEmail = user.email;
            }

            getCurrentUserEmail();

            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return DailySummaryPage(DailyLogPresenter(), DateTime.now(), userEmail);
            }));
          },
        ),
      ],
    ),
  );
}