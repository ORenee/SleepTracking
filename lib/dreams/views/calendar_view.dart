import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/views/DailyLogView.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import 'package:firebase_auth/firebase_auth.dart';


import '../utils/Constants.dart';
import 'DailySummaryView.dart';

class Calendar extends StatefulWidget {
  const Calendar():super();

  @override
  State<Calendar> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<Calendar> {
  late DateTime _focusedDay;
  late DateTime _firstDay;
  late DateTime _lastDay;
  late DateTime _selectedDay;
  late CalendarFormat _calendarFormat;
  bool fillView = true;

  int getHashCode(DateTime key){
    return key.day * 1000000 + key.month * 10000 + key.year;
  }

  final _auth = FirebaseAuth.instance;
  dynamic user;
  late String userEmail;

  void getCurrentUserEmail() async {
    user = _auth.currentUser!;
    userEmail = user.email;
  }

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _firstDay = DateTime.now().subtract(const Duration(days: 1000));
    _lastDay = DateTime.now().add(const Duration(days: 1000));
    _selectedDay = DateTime.now();
    _calendarFormat = CalendarFormat.month;
    fillView = true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navBar("Calendar", context),
      endDrawer: hamburgerMenu(context),
      body: TableCalendar(
            shouldFillViewport: fillView,
            calendarFormat: _calendarFormat,
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
                if(format == CalendarFormat.month){
                  fillView = true;
                } else{
                  fillView = false;
                }
              });
            },
            onDaySelected: (date, events) {
              getCurrentUserEmail();
              Navigator.push(context, MaterialPageRoute(builder: (context) => DailySummaryPage(DailyLogPresenter(), date, userEmail)));
            },
            focusedDay: _focusedDay,
            firstDay: _firstDay,
            lastDay: _lastDay,
            calendarStyle: CalendarStyle(
              weekendTextStyle: TextStyle(
                color: AppColors.black,
              ),
              weekendDecoration: BoxDecoration(
                border: Border.all(color: AppColors.lightPink),
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: AppColors.pink,
                shape: BoxShape.circle,
              ),
              defaultDecoration: BoxDecoration(
                border: Border.all(color: AppColors.lightPink),
                shape: BoxShape.circle,
              ),
            ),
            calendarBuilders: CalendarBuilders(
              headerTitleBuilder: (context, day) {
                return Container(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(day.toString()),
              );
            },
          ),
        ),
    );
  }
}