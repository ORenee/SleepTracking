
import 'package:units/dreams/viewmodel/DailyLogData.dart';
import 'package:units/dreams/viewmodel/Database.dart';
import 'package:units/dreams/viewmodel/Dream.dart';


class DreamsPresenterBase {
  Future<List<DailyLogData>> getDreams(String username) async { return <DailyLogData>[];}
  Future<DailyLogData> getDream(String username, DateTime date) async {return DailyLogData.empty();}
  Future<void> saveDream(String title, String description) async {}
}

class DreamsPresenter implements DreamsPresenterBase{
  Database database = Database();


  @override
  Future<List<DailyLogData>> getDreams(String username) async {
    return await database.getAllDreams(username);
  }

  Future<DailyLogData> getDream(String username, DateTime date) async {
    return await database.getDream(username, date);
  }

  Future<void> saveDream(String title, String description) async{

  }
}
