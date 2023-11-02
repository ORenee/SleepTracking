import 'package:flutter/material.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<SchedulePage> {

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     backgroundColor: Colors.deepPurpleAccent,
  //     appBar: AppBar(
  //       centerTitle: true,
  //       backgroundColor: Colors.deepPurpleAccent,
  //       elevation: 0.0,
  //       title: const Text("Weekly Schedule"),
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [

          //monday
          Container(
            constraints: BoxConstraints.expand(
              height: Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 200.0,
            ),
            padding: const EdgeInsets.all(8.0),
            margin: const EdgeInsets.all(50.0),
            color: Colors.purple,
            alignment: Alignment.center,
            // height: 69,
            // width: 400,
            child: Text('Monday',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(color: Colors.white)),
          ),

          //tuesday
          Container(
            constraints: BoxConstraints.expand(
              height: Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 + 200.0,
            ),
            padding: const EdgeInsets.all(8.0),
            margin: const EdgeInsets.all(50.0),
            color: Colors.purple,
            alignment: Alignment.center,
            // height: 69,
            // width: 400,
            child: Text('Tuesday',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(color: Colors.white)),
            // margin: const EdgeInsets.all(50.0),
            // color: Colors.purple,
            // alignment: Alignment.center,
            // height: 69,
            // width: 400,
          )
        ],
      )
    );
  }
}