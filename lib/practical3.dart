import 'package:flutter/material.dart';

class Practical3 extends StatelessWidget {
  const Practical3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.greenAccent[100],
        title: Text("POTSEC SHOP",   style: TextStyle(fontWeight: FontWeight.bold),),
      ),


      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0
            ),
            child: Container(
              child: Row(

                children: [
                  Column(
                    children: [
                      Text("Summer Collection" ,style: TextStyle(
                        color: Colors.white,
                      ),),
                      Text("Discover modern fashion with amazing deals" , style: TextStyle(
                        color: Colors.grey,
                      ),),

                    ],

                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  ),
                ],

              ) ,

              decoration: BoxDecoration(
                borderRadius:BorderRadius.circular(10) ,
                color: Colors.indigo[500],
              ),

              height: 70,
              width: double.infinity,

            ),


          ),

          Text("Categories" ,style: TextStyle(
            fontWeight: FontWeight.bold ,
          ),),

          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  decoration:BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(40),
                  ) ,
                  height: 30,
                  width: 50,

                ),

              ),


              Padding(
                padding: const EdgeInsets.all(50.0),
                child: Container(
                  decoration:BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(40),
                  ) ,
                  height: 30,
                  width: 50,

                ),
              ),


              Padding(
                padding: const EdgeInsets.all(50.0),
                child: Container(
                  decoration:BoxDecoration(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(40),
                  ) ,
                  height: 30,
                  width: 50,

                ),
              ),


              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Container(
                  decoration:BoxDecoration(
                    color: Colors.yellowAccent,
                    borderRadius: BorderRadius.circular(40),
                  ) ,
                  height: 30,
                  width: 50,

                ),

              ),

            ],
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Phones"),
                Text("Watches"),
                Text("Laptops"),
                Text("Audio"),
              ],
            ),
          ),



          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(70.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  height: 100,
                  width: 100,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(70.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                      color: Colors.purpleAccent,
                    
                  ),
                  height: 100,
                  width: 100,
                ),
              ),
            ],
          )



            ],
          ),

          );












  }
}
