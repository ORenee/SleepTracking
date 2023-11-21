import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Dream {

  DateTime date;
  String title;
  String description;

  Dream(this.date, this.title, this.description);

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