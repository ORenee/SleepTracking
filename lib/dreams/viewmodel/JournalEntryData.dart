import 'package:units/dreams/utils/Constants.dart';

import '../utils/Quality.dart';

class JournalEntryData {
  String title;
  String description;
  //TODO: add tags

  // constructor - auto assigns values to variables
  JournalEntryData(
      this.title,
      this.description,
  );

  // empty constructor - assigns default values to variables
  JournalEntryData.empty():
        title = "",
        description = "";

  // convert JournalEntryData to map for database storage
  Map<String, dynamic> toMap() {
    return {
      JOURNAL_TITLE_FIELD: title,
      JOURNAL_DESCRIPTION_FIELD: description,
    };
  }
}
