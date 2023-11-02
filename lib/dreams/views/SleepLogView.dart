import 'package:flutter/material.dart';
import 'package:units/dreams/utils/SleepQuality.dart';
import 'package:units/dreams/views/components/TimeSelector.dart';
import 'package:intl/intl.dart';

class SleepLogView {
  void updateAsleepTime(TimeOfDay newTime){}
  void updateAwakeTime(TimeOfDay newTime){}
  void updateHasDream(bool dream){}
  void updateHasNightmare(bool nightmare){}
  void updateSleepQuality(SleepQuality quality){}
  void updateTimesWokenUp(int count){}
}

class SleepLogScreen extends StatefulWidget {
  @override
  _SleepLogScreenState createState() => _SleepLogScreenState();
}

class _SleepLogScreenState extends State<SleepLogScreen> implements SleepLogView {
  //TODO: get these values from the database through the presenter, if this is a new log use these values otherwise use existing ones
  TimeOfDay asleepTime = TimeOfDay.now();
  TimeOfDay awakeTime = TimeOfDay.now();
  DateTime date = DateTime.now();
  bool hasDream = false;
  bool hasNightmare = false;
  SleepQuality? selectedSleepQuality = SleepQuality.excellent;
  int timesWokenUp = 1;


  @override
  Widget build(BuildContext context) {
    final List<DropdownMenuEntry<SleepQuality>> sleepQualityEntries =
      <DropdownMenuEntry<SleepQuality>>[];
    // Convert all the values of SleepQuality enum into DropDownMenuEntry
    for(final SleepQuality descriptor in SleepQuality.values) {
      sleepQualityEntries.add(
        DropdownMenuEntry<SleepQuality> (
          value: descriptor, label: descriptor.name
        )
      );
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.all(15)),
              Text(
                DateFormat("EEEE MMMM d, y").format(date),
                style: TextStyle(
                    fontSize: 20
                ),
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
              Row(
                  children: [
                    Checkbox(
                      value: hasDream,
                      onChanged: (selected) {
                        if (selected != null) {
                          updateHasDream(selected);

                          // Reset nightmare checkbox if dream checkbox is unselected
                          if(!selected)
                            updateHasNightmare(false);
                        }
                      },
                    ),
                    Text('Dreamt')
                  ]
              ),
              Row(
                  children: [
                    Checkbox(
                      value: hasNightmare,
                      // Only enable the nightmare checkbox if the user has dreamt
                      onChanged: !hasDream ? null : (selected) {
                        if (selected != null)
                          updateHasNightmare(selected);
                      },
                    ),
                    Text('Had a Nightmare')
                  ]
              ),
              Padding(padding: EdgeInsets.all(5)),
              Text('Sleep Quality'),
              Padding(padding: EdgeInsets.all(2)),
              DropdownMenu<SleepQuality>(
                dropdownMenuEntries: sleepQualityEntries,
                onSelected: (SleepQuality? quality) {
                  if(quality != null)
                    updateSleepQuality(quality);
                },
                initialSelection: selectedSleepQuality,
              ),
              Padding(padding: EdgeInsets.all(10)),
              Text('Woke Up'),
              TimesWokenUpCounter(
                  initialCount: timesWokenUp,
                  onCountChanged: updateTimesWokenUp
              ),
              ElevatedButton(
                  onPressed: () { }, // TODO: log sleep details in database
                  child: Text('Log Sleep Data'),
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
  void updateHasDream(bool dream) {
    setState(() {
      hasDream = dream;
    });
  }

  @override
  void updateHasNightmare(bool nightmare) {
    setState(() {
      hasNightmare = nightmare;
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
  const TimesWokenUpCounter({
    super.key,
    required this.initialCount,
    required this.onCountChanged
  });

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
            onPressed: (count == 1) ? null : () {
              count--;
              widget.onCountChanged(count);
            },
            icon: Icon(Icons.remove_circle_outline)
        ),
        Text(count.toString() + " ${(count == 1) ? 'time' : 'times'}"),
        IconButton(
            onPressed: () {
              count++;
              widget.onCountChanged(count);
            },
            icon: Icon(Icons.add_circle_outline)
        )
      ],
    );
  }
}
