import 'package:flutter/material.dart';

class TimeSelectorButton extends StatefulWidget {
  final TimeOfDay startTime;
  final Function(TimeOfDay) onChangeTime;

  TimeSelectorButton({
    required this.startTime,
    required this.onChangeTime,
  });

  @override
  State<TimeSelectorButton> createState()=> _TimeSelectorButtonState();
}

class _TimeSelectorButtonState extends State<TimeSelectorButton> {
  @override
  Widget build(BuildContext context) {
    TimeOfDay time = widget.startTime;
    return OutlinedButton(
      onPressed: () async {
        final TimeOfDay? newTime = await showTimePicker(
          context: context,
          initialTime: time,
          initialEntryMode: TimePickerEntryMode.inputOnly
        );
        if(newTime != null) {
          time = newTime;
          widget.onChangeTime(time);
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(time.format(context)),
          Icon(Icons.arrow_circle_right),
        ],
      ),
    );
  }
}
