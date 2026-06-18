import 'package:flutter/material.dart';
import 'package:new_app2/utilx15/kikutiya.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final double horizontalPadding = 10;
  final double verticalPadding = 15;
  //final IconData myBulb = Icons.bubble_chart_rounded;
  //final IconData myTv = Icons.bubble_chart_rounded;
  //final IconData myAc = Icons.bubble_chart_rounded;
  //final IconData mySpeaker = Icons.bubble_chart_rounded;

  List MySmartDevices = [
    //[nameOfDevice,  path/icon, activation status]
    //['Light', myBulb, false],
    //['Television', myTv, false],
    //['Air Conditioning', myAc, false],
    //['smartLight', myBulb, false],
    ['Light', Icons.lightbulb, true],
    ['TV', Icons.tv, false],
    ['AC', Icons.ac_unit, false],
    ['Speaker', Icons.speaker, false],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      //appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              //my custom bar
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.menu_open_sharp, size: 45, color: Colors.black),
          
                    Icon(Icons.person, size: 45, color: Colors.black),
                  ],
                ),
              ),
          
              const SizedBox(height: 20),
              //Welcome mukian.
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome Home Mr'),
                    Text(
                      'Mukian Mayan',
                      style: TextStyle(fontSize: 40, color: Colors.brown[600]),
                    ),
                  ],
                ),
              ),
          
              //smart device section.
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: horizontalPadding,
                  //vertical: verticalPadding,
                ),
                child: Text(
                  'Smart deices',
                  style: TextStyle(fontSize: 25, color: Colors.amber),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: MySmartDevices.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1/1.3,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                  ),
                  itemBuilder: (context, index) {
                    return Kikutiya(
                      deviceName: MySmartDevices[index][0],
                      deviceIcon: MySmartDevices[index][1],
                      isOn: MySmartDevices[index][2],
                    );
                    //Padding(
                    //padding: const EdgeInsets.all(8.0),
                    //child: Container(color: Colors.cyan,),
                    //);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
