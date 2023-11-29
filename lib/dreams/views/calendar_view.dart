import 'package:table_calendar/table_calendar.dart';
import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/DailyLogPresenter.dart';
import 'package:units/dreams/views/DailyLogView.dart';
import 'package:units/dreams/views/components/Navigation.dart';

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

  int getHashCode(DateTime key){
    return key.day * 1000000 + key.month * 10000 + key.year;
  }

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _firstDay = DateTime.now().subtract(const Duration(days: 1000));
    _lastDay = DateTime.now().add(const Duration(days: 1000));
    _selectedDay = DateTime.now();
    _calendarFormat = CalendarFormat.month;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navBar("Calendar", context),
      endDrawer: hamburgerMenu(context),
      body: ListView(
        children: [
          TableCalendar(
            calendarFormat: _calendarFormat,
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onDaySelected: (date, events) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DailyLogPage(DailyLogPresenter(), date, "katie sjobeck")));
            },
            focusedDay: _focusedDay,
            firstDay: _firstDay,
            lastDay: _lastDay,
            calendarStyle: const CalendarStyle(
                weekendTextStyle: TextStyle(
                  color: Colors.purple,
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
        ],
      ),
    );
  }
}