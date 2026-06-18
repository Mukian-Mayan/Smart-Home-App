import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Kikutiya extends StatelessWidget {
  final String deviceName;
  final IconData deviceIcon;
  final bool isOn;

  const Kikutiya({
    super.key,
    required this.deviceName,
    required this.deviceIcon,
    required this.isOn,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadiusDirectional.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          
          children: [
            //const SizedBox(height: 10),
            Icon(deviceIcon, size: 90),
            //const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                
                children: [
                  Text(deviceName, style: TextStyle(fontSize: 20)),
                  //SizedBox(width: 15),
                  CupertinoSwitch(value: false, onChanged: (value) {}),
                ],
              ),
            ),
            //Icon(isOn ? Icons.toggle_on : Icons.toggle_off),
            //Icon(isOn ? Icons.toogle_on : Icons.toogle_off),
          ],
        ),
      ),
    );
  }
}
