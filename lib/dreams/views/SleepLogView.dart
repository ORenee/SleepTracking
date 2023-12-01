import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/components/QualitySelector.dart';
import 'package:units/dreams/views/components/TimeSelector.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/views/components/Navigation.dart';
import '../utils/Constants.dart';
import '../viewmodel/SleepData.dart';

class SleepLogView {
  void updateAsleepTime(TimeOfDay newTime) {}

  void updateAwakeTime(TimeOfDay newTime) {}

  void updateHadDream(bool dream) {}

  void updateHadNightmare(bool nightmare) {}

  void updateSleepQuality(Quality quality) {}

  void updateTimesWokenUp(int count) {}
}

class SleepLogPage extends StatefulWidget {
  final Function (SleepData data) onLogClicked;
  final SleepData sleepData;

  SleepLogPage(this.sleepData, this.onLogClicked);

  @override
  _SleepLogPageState createState() => _SleepLogPageState();
}

class _SleepLogPageState extends State<SleepLogPage> implements SleepLogView {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.green, width: 2),
            color: AppColors.white
          ),
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Asleep At',
                style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
              ),
              TimeSelectorButton(
                startTime: widget.sleepData.getBedTime(),
                onChangeTime: (newTime) {
                  updateAsleepTime(newTime);
                },
              ),
              Padding(padding: EdgeInsets.all(5)),
              Text(
                'Awake At',
                style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
              ),
              TimeSelectorButton(
                startTime: widget.sleepData.getWakeUpTime(),
                onChangeTime: (newTime) {
                  updateAwakeTime(newTime);
                },
              ),
              Padding(padding: EdgeInsets.all(5)),
              Row(children: [
                Checkbox(
                  value: widget.sleepData.hadDream,
                  onChanged: (selected) {
                    if (selected != null) {
                      updateHadDream(selected);

                      // Reset nightmare checkbox if dream checkbox is unselected
                      if (!selected) updateHadNightmare(false);
                    }
                  },
                  activeColor: AppColors.pink,
                ),
                Text('Had a Dream')
              ]),
              Row(children: [
                Checkbox(
                  value: widget.sleepData.hadNightmare,
                  // Only enable the nightmare checkbox if the user has dreamt
                  onChanged: !widget.sleepData.hadDream
                      ? null
                      : (selected) {
                          if (selected != null) updateHadNightmare(selected);
                        },
                  activeColor: AppColors.pink,
                ),
                Text('Had a Nightmare')
              ]),
              Padding(padding: EdgeInsets.all(5)),
              Text(
                'Sleep Quality',
                style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
              ),
              Padding(padding: EdgeInsets.all(2)),
              QualitySelector(
                  initialQuality: widget.sleepData.sleepQuality,
                  onChangeSelection: (newSelection) { updateSleepQuality(newSelection); }
              ),
              Padding(padding: EdgeInsets.all(10)),
              Text(
                'Woke Up',
                style: TextStyle(fontSize: 20, color: AppColors.darkGreen),
              ),
              TimesWokenUpCounter(
                initialCount: widget.sleepData.timesWokenUp,
                onCountChanged: updateTimesWokenUp
              ),
              Padding(padding: EdgeInsets.all(10)),
              PrimaryButton(
                title: "Log Sleep Data",
                onPress: () {
                  widget.onLogClicked(widget.sleepData);
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (BuildContext context) {
                    return SleepStatsPage(new SleepStatsPresenter());
                  }));
                },
              ),
            ],
          ),
        ),
    );
  }

  @override
  void updateAsleepTime(TimeOfDay newTime) {
    setState(() {
      widget.sleepData.setBedTime(newTime);
    });
  }

  @override
  void updateAwakeTime(TimeOfDay newTime) {
    setState(() {
      widget.sleepData.setWakeUpTime(newTime);
    });
  }

  @override
  void updateHadDream(bool dream) {
    setState(() {
      widget.sleepData.hadDream = dream;
    });
  }

  @override
  void updateHadNightmare(bool nightmare) {
    setState(() {
      widget.sleepData.hadNightmare = nightmare;
    });
  }

  @override
  void updateSleepQuality(Quality sleepQuality) {
    setState(() {
      widget.sleepData.sleepQuality = sleepQuality;
    });
  }

  @override
  void updateTimesWokenUp(int count) {
    setState(() {
      widget.sleepData.timesWokenUp = count;
    });
  }
}

class TimesWokenUpCounter extends StatefulWidget {
  const TimesWokenUpCounter(
      {super.key, required this.initialCount, required this.onCountChanged});

  final int initialCount;
  final Function(int) onCountChanged;

  @override
  State<TimesWokenUpCounter> createState() => _TimesWokenUpCounterState();
}

class _TimesWokenUpCounterState extends State<TimesWokenUpCounter> {
  @override
  Widget build(BuildContext context) {
    int count = widget.initialCount;
    return Row(
      children: [
        IconButton(
            onPressed: (count == 0)
                ? null
                : () {
                    count--;
                    widget.onCountChanged(count);
                  },
            icon: Icon(Icons.remove_circle_outline)),
        Text(count.toString() + " ${(count == 1) ? 'time' : 'times'}"),
        IconButton(
            onPressed: () {
              count++;
              widget.onCountChanged(count);
            },
            icon: Icon(Icons.add_circle_outline))
      ],
    );
  }
}
