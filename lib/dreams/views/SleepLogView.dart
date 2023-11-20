import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/utils/Quality.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/components/TimeSelector.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/views/components/Navigation.dart';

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
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones
  // TimeOfDay asleepTime = TimeOfDay.now();
  // TimeOfDay awakeTime = TimeOfDay.now();
  // DateTime date = DateTime.now();
  // bool hadDream = false;
  // bool hadNightmare = false;
  // Quality selectedSleepQuality = Quality.excellent;
  // int timesWokenUp = 1;

  @override
  Widget build(BuildContext context) {
    final List<DropdownMenuEntry<Quality>> sleepQualityEntries =
        <DropdownMenuEntry<Quality>>[];
    // Convert all the values of SleepQuality enum into DropDownMenuEntry
    for (final Quality descriptor in Quality.values) {
      sleepQualityEntries.add(DropdownMenuEntry<Quality>(
          value: descriptor, label: descriptor.name));
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Asleep At'),
              TimeSelectorButton(
                startTime: widget.sleepData.getBedTime(),
                onChangeTime: (newTime) {
                  updateAsleepTime(newTime);
                },
              ),
              Padding(padding: EdgeInsets.all(5)),
              Text('Awake At'),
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
                ),
                Text('Had a Nightmare')
              ]),
              Padding(padding: EdgeInsets.all(5)),
              Text('Sleep Quality'),
              Padding(padding: EdgeInsets.all(2)),
              DropdownMenu<Quality>(
                dropdownMenuEntries: sleepQualityEntries,
                onSelected: (Quality? quality) {
                  if (quality != null) updateSleepQuality(quality);
                },
                initialSelection: widget.sleepData.sleepQuality,
              ),
              Padding(padding: EdgeInsets.all(10)),
              Text('Woke Up'),
              TimesWokenUpCounter(
                  initialCount: widget.sleepData.timesWokenUp,
                  onCountChanged: updateTimesWokenUp),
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
            onPressed: (count == 1)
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
