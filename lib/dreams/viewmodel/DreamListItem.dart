import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DreamListItem {

  DateTime date;
  String title;
  String description;

  DreamListItem(this.date, this.title, this.description);

  DreamListItem.empty():
      date = DateTime.now(),
      title = "",
      description = "";

  String getDateFormattedShort(){
    return DateFormat("M/d").format(date);
  }

  String getDateFormattedLong(){
    return DateFormat(DateFormat.MONTH_WEEKDAY_DAY).format(date);
  }

  String getTitle(){
    return title;
  }

  String getDescription(){
    return description;
  }

}