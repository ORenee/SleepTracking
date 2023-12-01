
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/Database.dart';
import 'package:units/dreams/viewmodel/DreamListItem.dart';


class DreamsPresenterBase {
  Future<List<DreamListItem>> getDreams(String username) async { return <DreamListItem>[];}
  Future<DreamListItem> getDream(String username, DateTime date) async {return DreamListItem.empty();}
  Future<void> saveDream(String title, String description) async {}
}

class DreamsPresenter implements DreamsPresenterBase{
  Database database = Database();


  @override
  Future<List<DreamListItem>> getDreams(String username) async {
    return await database.getAllDreams(username);
  }

  Future<DreamListItem> getDream(String username, DateTime date) async {
    return await database.getDream(username, date);
  }

  Future<void> saveDream(String title, String description) async{

  }
}
