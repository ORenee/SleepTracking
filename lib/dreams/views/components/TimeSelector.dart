import 'package:flutter/material.dart';

import '../../utils/Constants.dart';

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
      style: OutlinedButton.styleFrom(foregroundColor: AppColors.pink),
      onPressed: () async {
        final TimeOfDay? newTime = await showTimePicker(
          context: context,
          initialTime: time,
          initialEntryMode: TimePickerEntryMode.inputOnly,
          builder: (BuildContext context, Widget? child) {
            return Theme(
              data: Theme.of(context).copyWith(
                  colorScheme: const ColorScheme.light(
                    primary: AppColors.pink,
                  )
              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(),
                child: child!,
              )
            );
          }
        );
        if(newTime != null) {
          time = newTime;
          widget.onChangeTime(time);
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(time.format(context), style: DefaultTextStyle.of(context).style),
          Icon(Icons.arrow_circle_right),
        ],
      ),
    );
  }
}
