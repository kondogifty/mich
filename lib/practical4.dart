import 'package:flutter/material.dart';

class Practical4 extends StatelessWidget {
  const Practical4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
      ),
      appBar: AppBar(
        backgroundColor: Colors.grey[300],
        title: CircleAvatar(
          radius: 20,
          child: Text("A", style: TextStyle(
            color: Colors.white,
          ),),
          backgroundColor: Colors.purple,
        ),


      ),


      body: Column(
        children: [
         Padding(
           padding: const EdgeInsets.all(8.0),
           child: Container(
             height: 70,
             width: 400,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: Colors.purpleAccent[200],

            ),
             child: Column(
               children: [
                 Row(

                 )

               ],
             ),
             
           ),
           
           

         ),

          Padding(
            padding: const EdgeInsets.all(11.0),
            child: Container(
              child: Text("Thu 10:00"),
              height: 200,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.white,

                

              ),
            ),

          )
        ],






      ),
    );







  }
}
