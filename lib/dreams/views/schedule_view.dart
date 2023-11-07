import 'package:flutter/material.dart';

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
    const backroundColor = const Color(0xff83C760);

    String alarmTime = '11:00am';

    String dayOfWeek = '';

    final ButtonStyle editButtonStyle = ElevatedButton.styleFrom(
      //alignment: Align
      padding: EdgeInsets.all(12),
    );

     Container testContainer = Container(
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.all(10.0),
        color: Color(0xfffb607f),
        alignment: Alignment.center,
        child: Text(alarmTime,
            style: Theme.of(context)
                .textTheme
                .headlineMedium!
                .copyWith(color: Colors.white)),);

    Row testRow = Row(
        children: [
          Text('Monday',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(color: Colors.white)),
          Spacer(),
          ElevatedButton(
            style: editButtonStyle,
            onPressed: () {
              // Navigator.of(context).push(
              // MaterialPageRoute(builder: (context) => _EditPageState()),
              //   );
              },
            child:
            Text('Edit Schedule'),
          ),
        ]
    );

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xff83C760),
        body: ListView(
          children: [

            //monday
            testRow,
            //  Row(
            //   children: [
            //   Text('Monday',
            //       style: Theme.of(context)
            //       .textTheme
            //       .headlineMedium!
            //       .copyWith(color: Colors.white)),
            //
            //    Spacer(),
            //
            //    // Align(
            //    //   alignment: Alignment.centerRight,
            //      ElevatedButton(
            //       style: editButtonStyle,
            //       onPressed: () { },
            //       child:
            //         Text('Edit Schedule'),
            //       ),
            //
            // ]),
            testContainer,
            //Container(
                //   padding: const EdgeInsets.all(8.0),
                //   margin: const EdgeInsets.all(10.0),
                //   color: Color(0xfffb607f),
                //   alignment: Alignment.center,
                //   child: Text(wakeTime,
                //     style: Theme.of(context)
                //         .textTheme
                //         .headlineMedium!
                //         .copyWith(color: Colors.white)),
                // ),
            testContainer,
            // Container(
            //     padding: const EdgeInsets.all(8.0),
            //     margin: const EdgeInsets.all(10.0),
            //     color: Color(0xfffb607f),
            //     alignment: Alignment.center,
            //     child: Text('[Bed time]',
            //         style: Theme.of(context)
            //             .textTheme
            //             .headlineMedium!
            //             .copyWith(color: Colors.white)),
            //   ),

              //tuesday
              Text('Tuesday',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: Colors.blue)),
              Container(
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.all(10.0),
                color: Color(0xfffb607f),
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
                color: Color(0xfffb607f),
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
                    color: Color(0xfffb607f),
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
                    color: Color(0xfffb607f),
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
                    color: Color(0xfffb607f),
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
                    color: Color(0xfffb607f),
                    alignment: Alignment.center,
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
                    color: Color(0xfffb607f),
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
                    color: Color(0xfffb607f),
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
                color: Color(0xfffb607f),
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
                color: Color(0xfffb607f),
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
                color: Color(0xfffb607f),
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
                color: Color(0xfffb607f),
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