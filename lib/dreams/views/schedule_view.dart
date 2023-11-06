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
    return MaterialApp(
      home: Scaffold(
        body: ListView(
          children: [
            //monday
            Text('Monday',
                  style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(color: Colors.blue)),
            Container(
                  padding: const EdgeInsets.all(8.0),
                  margin: const EdgeInsets.all(10.0),
                  color: Colors.purple,
                  alignment: Alignment.center,
                  child: Text('[Wake time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
                ),
            Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Bed time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              ),

              //tuesday
              Text('Tuesday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Wake time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              ),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Bed time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              ),

            //wednesday
              Text('Wednesday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(10.0),
                    color: Colors.purple,
                    alignment: Alignment.center,
                    child: Text('[Wake time]',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.white)),
                  ),
              Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(10.0),
                    color: Colors.purple,
                    alignment: Alignment.center,
                    child: Text('[Bed time]',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.white)),
                  ),

                  //thursday
              Text('Thursday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(10.0),
                    color: Colors.purple,
                    alignment: Alignment.center,
                    // height: 69,
                    // width: 400,
                    child: Text('[Wake time]',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.white)),
                  ),
              Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(10.0),
                    color: Colors.purple,
                    alignment: Alignment.center,
                    // height: 69,
                    // width: 400,
                    child: Text('[Bed time]',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.white)),
                  ),

                  //friday
              Text('Friday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(10.0),
                    color: Colors.purple,
                    alignment: Alignment.center,
                    child: Text('[Wake time]',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.white)),
                  ),
              Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(10.0),
                    color: Colors.purple,
                    alignment: Alignment.center,
                    child: Text('[Bed time]',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .copyWith(color: Colors.white)),
                  ),
            //saturday
              Text('Saturday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Wake time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              ),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Bed time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              ),

              //sunday
              Text('Sunday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Wake time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              ),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.purple,
                alignment: Alignment.center,
                child: Text('[Bed time]',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: Colors.white)),
              )

          ],
        ),
      ),
    );
  }
}

// return Center(
    //   child: Column(
    //     children: [
    //       Spacer(),
    //
    //       //monday
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Wake time]',
    //           style: Theme.of(context)
    //               .textTheme
    //               .headlineMedium!
    //               .copyWith(color: Colors.white)),
    //       ),
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Bed time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //
    //       Spacer(),
    //
    //       //tuesday
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Wake time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Bed time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //
    //       Spacer(),
    //       //wednesday
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Wake time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Bed time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //
    //       Spacer(),
    //
    //       //thursday
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Wake time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Bed time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //
    //       Spacer(),
    //
    //       //friday
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Wake time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //       Container(
    //         padding: const EdgeInsets.all(8.0),
    //         margin: const EdgeInsets.all(10.0),
    //         color: Colors.purple,
    //         alignment: Alignment.center,
    //         // height: 69,
    //         // width: 400,
    //         child: Text('[Bed time]',
    //             style: Theme.of(context)
    //                 .textTheme
    //                 .headlineMedium!
    //                 .copyWith(color: Colors.white)),
    //       ),
    //
    //       Spacer()
    //
    //     ],
    //   )
    // );
//   }
// }