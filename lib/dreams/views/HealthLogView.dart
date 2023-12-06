import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/utils/DataValadation.dart';
import 'package:units/dreams/views/components/MeasurementTextField.dart';

import '../presenter/SleepStatsPresenter.dart';
import '../utils/Constants.dart';
import '../viewmodel/HealthData.dart';
import 'SleepStatsView.dart';
import 'components/CustomWidgets.dart';
import 'components/Navigation.dart';

class HealthLogView {
  void updateCaloriesConsumed(int calories) {}
  void updateCaffeineConsumed(int caffeine) {}
  void updateSugarConsumed(int sugar) {}
  void updateHoursExercised(int hours) {}
  void updateMinutesExercised(int minutes) {}
}

class HealthLogPage extends StatefulWidget {
  final Function (HealthData data) onLogClicked;
  final HealthData healthData;

  HealthLogPage(this.healthData, this.onLogClicked);

  @override
  _HealthLogPageState createState() => _HealthLogPageState();
}


class _HealthLogPageState extends State<HealthLogPage> implements HealthLogView {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.green, width: 2),
            color: AppColors.white
        ),
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Calories Consumed',
              style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
            ),
            MeasurementTextField(
                initialValue: widget.healthData.calories,
                unit: 'calories',
                onChanged: (newValue) { updateCaloriesConsumed(newValue); }
            ),
            Padding(padding: EdgeInsets.all(20)),
            Text(
              'Caffeine Consumed',
              style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
            ),
            MeasurementTextField(
                initialValue: widget.healthData.caffeine,
                unit: 'mg',
                onChanged: updateCaffeineConsumed
            ),
            Padding(padding: EdgeInsets.all(20)),
            Text(
              'Sugar Consumed',
              style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
            ),
            MeasurementTextField(
                initialValue: 0,
                unit: 'grams',
                onChanged: (newValue) { }
            ),
            Padding(padding: EdgeInsets.all(20)),
            Text(
              'Time Exercised',
              style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
            ),
            Row(
              children: [
                Expanded (
                  child: MeasurementTextField(
                    initialValue: widget.healthData.hoursExercised,
                    unit: 'hours',
                    onChanged: updateHoursExercised,
                  )
                ),
                Padding(padding: EdgeInsets.all(10)),
                Expanded(
                  child: MeasurementTextField(
                    initialValue: widget.healthData.minutesExercised,
                    unit: 'minutes',
                    onChanged: updateMinutesExercised,
                  )
                )
              ],
            ),
            Padding(padding: EdgeInsets.all(20)),
            PrimaryButton(
              title: "Save Health Data",
              onPress: () {
                widget.onLogClicked(widget.healthData);
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (BuildContext context) {
                  return SleepStatsPage(new SleepStatsPresenter());
                }));
              }
            ),
          ]
        ),
      ),
    );
  }

  @override
  void updateCaloriesConsumed(int calories) {
    setState(() {
      widget.healthData.calories = DataValadation().checkHealthLogInput(calories);
    });
  }

  @override
  void updateCaffeineConsumed(int caffeine) {
    setState(() {
      widget.healthData.caffeine = DataValadation().checkHealthLogInput(caffeine);
    });
  }

  @override
  void updateSugarConsumed(int sugar) {
    setState(() {
      widget.healthData.sugar = DataValadation().checkHealthLogInput(sugar);
    });
  }

  @override
  void updateHoursExercised(int hours) {
    setState(() {
      widget.healthData.hoursExercised = DataValadation().checkHourTime(hours);
    });
  }

  @override
  void updateMinutesExercised(int minutes) {
    setState(() {
      widget.healthData.minutesExercised = DataValadation().checkAlarmMinuteTime(minutes);
    });
  }
}
