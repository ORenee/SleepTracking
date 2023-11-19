import 'package:flutter/material.dart';
import 'package:units/dreams/presenter/SleepLogPresenter.dart';
import 'package:units/dreams/presenter/SleepStatsPresenter.dart';
import 'package:units/dreams/utils/SleepQuality.dart';
import 'package:units/dreams/views/SleepStatsView.dart';
import 'package:units/dreams/views/components/CustomWidgets.dart';
import 'package:units/dreams/views/components/TimeSelector.dart';
import 'package:intl/intl.dart';
import 'package:units/dreams/views/components/Navigation.dart';

class SleepLogView {
  void updateAsleepTime(TimeOfDay newTime) {}

  void updateAwakeTime(TimeOfDay newTime) {}

  void updateHadDream(bool dream) {}

  void updateHadNightmare(bool nightmare) {}

  void updateSleepQuality(SleepQuality quality) {}

  void updateTimesWokenUp(int count) {}
}

class SleepLogPage extends StatefulWidget {
  final SleepLogPresenter presenter;

  SleepLogPage(this.presenter);

  @override
  _SleepLogPageState createState() => _SleepLogPageState();
}

class _SleepLogPageState extends State<SleepLogPage> implements SleepLogView {
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones
  TimeOfDay asleepTime = TimeOfDay.now();
  TimeOfDay awakeTime = TimeOfDay.now();
  DateTime date = DateTime.now();
  bool hadDream = false;
  bool hadNightmare = false;
  SleepQuality selectedSleepQuality = SleepQuality.excellent;
  int timesWokenUp = 1;

  @override
  Widget build(BuildContext context) {
    final List<DropdownMenuEntry<SleepQuality>> sleepQualityEntries =
        <DropdownMenuEntry<SleepQuality>>[];
    // Convert all the values of SleepQuality enum into DropDownMenuEntry
    for (final SleepQuality descriptor in SleepQuality.values) {
      sleepQualityEntries.add(DropdownMenuEntry<SleepQuality>(
          value: descriptor, label: descriptor.name));
    }

    return Scaffold(
      appBar: navBar("Sleep Log", context),
      endDrawer: hamburgerMenu(context),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.all(15)),
              Text(
                DateFormat("EEEE MMMM d, y").format(date),
                style: TextStyle(fontSize: 20),
              ),
              Padding(padding: EdgeInsets.all(10)),
              Text('Asleep At'),
              TimeSelectorButton(
                startTime: asleepTime,
                onChangeTime: (newTime) {
                  updateAsleepTime(newTime);
                },
              ),
              Padding(padding: EdgeInsets.all(5)),
              Text('Awake At'),
              TimeSelectorButton(
                startTime: awakeTime,
                onChangeTime: (newTime) {
                  updateAwakeTime(newTime);
                },
              ),
              Padding(padding: EdgeInsets.all(5)),
              Row(children: [
                Checkbox(
                  value: hadDream,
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
                  value: hadNightmare,
                  // Only enable the nightmare checkbox if the user has dreamt
                  onChanged: !hadDream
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
              DropdownMenu<SleepQuality>(
                dropdownMenuEntries: sleepQualityEntries,
                onSelected: (SleepQuality? quality) {
                  if (quality != null) updateSleepQuality(quality);
                },
                initialSelection: selectedSleepQuality,
              ),
              Padding(padding: EdgeInsets.all(10)),
              Text('Woke Up'),
              TimesWokenUpCounter(
                  initialCount: timesWokenUp,
                  onCountChanged: updateTimesWokenUp),
              Padding(padding: EdgeInsets.all(10)),
              PrimaryButton(
                title: "Log sleep data",
                onPress: () {
                  widget.presenter.onLogClicked(
                      asleepTime,
                      awakeTime,
                      date,
                      hadDream,
                      hadNightmare,
                      selectedSleepQuality,
                      timesWokenUp);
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
      asleepTime = newTime;
    });
  }

  @override
  void updateAwakeTime(TimeOfDay newTime) {
    setState(() {
      awakeTime = newTime;
    });
  }

  @override
  void updateHadDream(bool dream) {
    setState(() {
      hadDream = dream;
    });
  }

  @override
  void updateHadNightmare(bool nightmare) {
    setState(() {
      hadNightmare = nightmare;
    });
  }

  @override
  void updateSleepQuality(SleepQuality sleepQuality) {
    setState(() {
      selectedSleepQuality = sleepQuality;
    });
  }

  @override
  void updateTimesWokenUp(int count) {
    setState(() {
      timesWokenUp = count;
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
