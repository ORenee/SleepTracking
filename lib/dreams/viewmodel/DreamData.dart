
import 'package:intl/intl.dart';

class DreamData {

  String title;
  String description;

  DreamData(this.title, this.description);

  DreamData.empty():
      title = "",
      description = "";
}