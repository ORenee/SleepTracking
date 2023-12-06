import 'package:units/dreams/utils/Constants.dart';

import '../utils/JournalTag.dart';

class JournalEntryData {
  int id;
  String title;
  String description;
  List<JournalTag> tags;

  // constructor - auto assigns values to variables
  JournalEntryData(
      this.id,
      this.title,
      this.description,
      this.tags
  );

  // empty constructor - assigns default values to variables
  JournalEntryData.empty(index):
        id = index,
        title = "",
        description = "",
        tags = <JournalTag>[];

  // convert JournalEntryData to map for database storage
  Map<String, dynamic> toMap() {
    List<String> tagStringArray = [];
    tags.forEach((element) { tagStringArray.add(element.label); });

    return {
      JOURNAL_ID_FIELD: id,
      JOURNAL_TITLE_FIELD: title,
      JOURNAL_DESCRIPTION_FIELD: description,
      JOURNAL_TAGS_FIELD: tagStringArray
    };
  }
}
