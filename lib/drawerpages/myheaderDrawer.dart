import 'package:flutter/material.dart';

class MyHeaderDrawer extends StatefulWidget {
  const MyHeaderDrawer({super.key});

  @override
  State<MyHeaderDrawer> createState() => _MyHeaderDrawerState();
}

class _MyHeaderDrawerState extends State<MyHeaderDrawer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green[700],
      width: double.infinity,
      height: 200,
      padding: EdgeInsets.only(top: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.only(bottom: 10),
            height: 70,
            decoration: BoxDecoration(
              shape:BoxShape.circle,
              image: DecorationImage(image:
              AssetImage("assets/images/randomprofile.jpg"))
            ),
          ),
          const SizedBox(height: 10,),
          Text("Emily",style: TextStyle(color: Colors.white,fontSize: 18),),
          Text("emily782@gmail.com",style: TextStyle(color: Colors.grey[200],fontSize: 14),)
        ],

      ),
    );
  }
}

