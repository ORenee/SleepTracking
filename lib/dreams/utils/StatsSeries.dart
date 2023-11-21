import 'package:charts_flutter/flutter.dart' as charts;
import 'package:flutter/foundation.dart';

class StatsSeries {
  final DateTime date;
  final int timeAsleep;

  StatsSeries(
      {
        required this.date,
        required this.timeAsleep
      }
  );
}