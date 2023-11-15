import 'package:flutter/material.dart';
import '../presenter/AlarmPresenter.dart';
import 'AlarmComponent.dart';
import 'package:units/dreams/views/components/Navigation.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class EditPage extends StatefulWidget {
   const EditPage({Key? key}) : super(key: key);

   @override
   _HomePageState createState () => _HomePageState();

}

class _EditPageState extends State<EditPage> {

  final ButtonStyle editButtonStyle = ElevatedButton.styleFrom(
    //alignment: Align
    padding: EdgeInsets.all(12),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xff83C760),
        body: ListView(
          children: [
             Row(
              children: [
              Text('Monday',
                  style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(color: Colors.white)),
               Spacer(),
                 ElevatedButton(
                  style: editButtonStyle,
                  onPressed: () { },
                  child:
                    Text('Edit Schedule'),
                  ),
            ]),
          ],
        ),
      ),
    );
  }

}


class _HomePageState extends State<SchedulePage> {

  @override
  Widget build(BuildContext context) {
    String wakeTime = '9:00am';
    String sleepTime = '11:00pm';

    final ButtonStyle editButtonStyle = ElevatedButton.styleFrom(
      //alignment: Align
      padding: EdgeInsets.all(12),
    );

    return MaterialApp(
      home: Scaffold(
        appBar: navBar("Schedule"),
        endDrawer: hamburgerMenu(context),
        backgroundColor: Color(0xff83C760),
        body: ListView(
          children: [
              //monday
              buildRow(context, editButtonStyle, 'Monday'),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),


              //tuesday
              buildRow(context, editButtonStyle, "Tuesday"),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),

            //wednesday

              buildRow(context, editButtonStyle, "Wednesday"),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),

                  //thursday
              buildRow(context, editButtonStyle, "Thursday"),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),

                  //friday
              buildRow(context, editButtonStyle, 'Friday'),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),

            //saturday
              buildRow(context, editButtonStyle, 'Saturday'),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),

              //sunday
              buildRow(context, editButtonStyle, 'Sunday'),
              buildWakeContainer(context, wakeTime),
              buildSleepContainer(context, sleepTime),
          ],
        ),
      ),
    );
  }

  //default container for each weekday, the only difference between these two is...
  //wether it is for sleepTime or wakeTime
  Container buildSleepContainer(BuildContext context, String sleepTime) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(10.0),
      color: Color(0xfffb607f),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
          }));
        },
        child: Text(
          sleepTime,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: Colors.white),
        ),
      ),
    );
  }

  Container buildWakeContainer(BuildContext context, String wakeTime) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(10.0),
      color: Color(0xfffb607f),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
          }));
        },
        child: Text(
          wakeTime,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(color: Colors.white),
        ),
      ),
    );
  }

  //default row for the text and the edit button
  Row buildRow(BuildContext context, ButtonStyle editButtonStyle, String dayOfWeek) {
    return Row(
      children: [
        Text(dayOfWeek,
            style: Theme.of(context)
                .textTheme
                .headlineMedium!
                .copyWith(color: Colors.white)),
        Spacer(),
        ElevatedButton(
          style: editButtonStyle,
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
            return AlarmHomePage(AlarmPresenter());
            }));},
          child:
          Text('Edit Schedule'),
        ),
      ]
  );
  }

}

