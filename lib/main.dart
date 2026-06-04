import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mich/practical2.dart';

import 'BottomNavBar.dart';
import 'firebase_options.dart';
import 'homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(Mich());
}


class Mich extends StatelessWidget {
  const Mich({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Bottomnavbar(),
      title: 'Gifty',
      debugShowCheckedModeBanner: false,
    );
  }
}


class Practical1 extends StatelessWidget {
  const Practical1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        drawer: Drawer(
          backgroundColor: Colors.blue,
          width: 200,
        ),

        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Potsec Practicals 1"),
        ),

        body: Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 50,
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
              ),


              Padding(
                padding: const EdgeInsets.only(
                ),

                child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Colors.grey,
                            Colors.blue,
                            Colors.green,
                          ]
                      ),
                      color:  Colors.blue[200],
                      border: BoxBorder.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    width: double.infinity,
                    height: 70,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Align(
                            alignment: AlignmentGeometry.centerLeft,
                            child: Text("Mobile Development")),

                        Text(" Learning Flutter and Dart is fun and easy"),

                      ],
                    )

                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Container(
                      color: Colors.orangeAccent,
                      width: 200,
                      height: 100,
                      child: Text("Container 1"),
                    ),
                    SizedBox(
                      width: 10,
                    ),

                    Container(
                      color: Colors.green,
                      width: 200,
                      height: 100,
                      child: Text("Container 2"),
                    ),
                  ],
                ),
              ),



              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                    color: Colors.purple[200],
                    width: 500,
                    height: 70,
                    child: Text("This a simple Flutter UI design Assignment")
                ),


              ),

            ]


        )
    );

  }
}



