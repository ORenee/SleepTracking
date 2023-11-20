import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MeasurementTextField extends StatefulWidget {
  final int initialValue;
  final String unit;
  final Function(int) onChanged;

  MeasurementTextField({
    required this.initialValue,
    required this.unit,
    required this.onChanged
  });

  @override
  State<MeasurementTextField> createState()=> _MeasurementTextFieldState();
}

class _MeasurementTextFieldState extends State<MeasurementTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        suffixIcon: Padding( //suffixIcon, this way it don't disappear when the TextField is unfocused
          padding: EdgeInsets.only(top: 12, left: 5),
          //padding to put closer to the line
          child: Text(widget.unit),
        ),
      ),
      initialValue: widget.initialValue.toString(),
      onChanged: (newValue) {
        widget.onChanged(int.parse(newValue));
      }
    );
  }
}
