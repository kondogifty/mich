import 'package:flutter/material.dart';
import 'package:mich/Practical5.dart';
import 'package:mich/main.dart';
import 'package:mich/practical3.dart';
import 'package:mich/practical4.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  final List<Widget>_pages=[
    Practical1(),
    Practical3(),
    Practical5(),

  ];
  int _currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (
            int newIndex
            ){
          setState(() {
            _currentIndex=newIndex;
          });
        },
          items: [
            BottomNavigationBarItem(
                icon:Icon(Icons.person),
              label: "Profile",
            ),

            BottomNavigationBarItem(
              icon:Icon(Icons.home),
              label: "Account",
            ),

            BottomNavigationBarItem(
              icon:Icon(Icons.call),
              label: "Contact Us",
            ),


          ]),
      appBar: AppBar(
        backgroundColor: Colors.red,
        title:
        Text("Nav Bar 1"),
      ),


      body: _pages[
        _currentIndex
      ],
    );
  }
}


