import '../utils/Quality.dart';

class JournalEntryData {
  String title;
  String description;
  Quality quality;
  //TODO: add tags

  // constructor - auto assigns values to variables
  JournalEntryData(
      this.title,
      this.description,
      this.quality
  );

  String getTitle(){
    return title;
  }

  String getDescription(){
    return description;
  }

  Quality getQuality(){
    return quality;
  }
}
