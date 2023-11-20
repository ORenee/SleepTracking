import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/dialog/mult_select_dialog.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

import '../../utils/Quality.dart';

/*
  A dropdown menu for all the values of the Quality enum
*/
class QualitySelector extends StatefulWidget {
  final Quality initialQuality;
  final Function(Quality) onChangeSelection;

  QualitySelector({
    required this.initialQuality,
    required this.onChangeSelection
  });

  @override
  State<QualitySelector> createState()=> _QualitySelectorState();
}

class _QualitySelectorState extends State<QualitySelector> {
  @override
  Widget build(BuildContext context) {

    final List<DropdownMenuEntry<Quality>> qualityEntries =
    <DropdownMenuEntry<Quality>>[];
    // Convert all the values of Quality enum into DropDownMenuEntry
    for (final Quality descriptor in Quality.values) {
      qualityEntries.add (
          DropdownMenuEntry<Quality> (
            value: descriptor,
            label: descriptor.name,
            leadingIcon: Container(
              decoration: BoxDecoration(
                color: descriptor.color,
                shape: BoxShape.circle,
              ),
              child: Padding(padding: EdgeInsets.all(5),),
            ),
          )
      );
    }

    return DropdownMenu<Quality>(
      dropdownMenuEntries: qualityEntries,
      onSelected: (Quality? quality) {
        widget.onChangeSelection(quality!);
      },
      initialSelection: widget.initialQuality,
    );
  }
}
