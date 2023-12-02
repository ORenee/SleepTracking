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
}
