
import 'package:units/dreams/viewmodel/Database.dart';
import 'package:units/dreams/viewmodel/Dream.dart';


class DreamsPresenterBase {
  Future<List<Dream>> getDreams() async { return <Dream>[];}
  Future<Dream> getDream(int id) async {return Dream(DateTime.now(), "", "");}
  Future<void> saveDream(String title, String description) async {}
}

class DreamsPresenter implements DreamsPresenterBase{
  Database database = Database();


  @override
  Future<List<Dream>> getDreams() async {

    final dreams = <Dream>[];
    dreams.add(Dream(DateTime(2023, 11, 5), "Spooky", "This is the description of the dream."));
    dreams.add(Dream(DateTime(2023, 11, 5), "Lorum Ipsum Lorum Ipsum Lorum Ipsum", "This is the description of the dream."));

    return dreams;
  }

  Future<Dream> getDream(int id) async {
    return Dream(DateTime(2023, 11, 5), "Spooky", "This is the description of the dream.");
  }

  Future<void> saveDream(String title, String description) async{

  }
}
