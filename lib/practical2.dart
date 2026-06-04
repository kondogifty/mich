import 'package:flutter/material.dart';

class Fausty extends StatelessWidget {
  const Fausty({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("POTSEC"),

      ),


      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: BoxBorder.all(
                  color: Colors.black,
                ),
                color:  Colors.grey[200],
                borderRadius:BorderRadius.circular(30) ,
              ),
              height: 300,
              width: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                CircleAvatar(

                  child: Text("GKAj", style: TextStyle(
                    color: Colors.white ,
                  ),),
                  radius: 40,
                  backgroundColor: Colors.black,


                ) ,


                  Text("Gifty Kondo", style: TextStyle(
                    color: Colors.black,
                    fontSize:20 ,
                    fontWeight: FontWeight.bold ,
                  ),),


                  Text("Mobile Developer"),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          border: BoxBorder.all(
                            color: Colors.white,

                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                          ),
                          child: Row(

                            children: [
                              Icon(Icons.location_on_rounded, size: 10,),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8.0,
                                ),
                                child: Text("Ejisu-Krapa", style: TextStyle(
                                fontSize:10 ,
                                  color: Colors.white
                                ) ,),
                              ),


                            ],
                          ),
                        ),
                        width: 100,
                        height: 30,

                      ),


                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          border: BoxBorder.all(
                            color: Colors.white,

                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                          ),
                          child: Row(

                            children: [
                              Icon(Icons.wallet, size: 10,),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8.0,
                                ),
                                child: Text("Open to Work", style: TextStyle(
                                    fontSize:10 ,
                                    color: Colors.white
                                ) ,),
                              ),


                            ],
                          ),
                        ),
                        width: 100,
                        height: 30,

                      ),


                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          border: BoxBorder.all(
                            color: Colors.white,

                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                          ),
                          child: Row(

                            children: [
                              Icon(Icons.flash_on,
                                color: Colors.yellow,
                                size: 10,),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8.0,
                                ),
                                child: Text("4 yrs exp", style: TextStyle(
                                    fontSize:10 ,
                                    color: Colors.white
                                ) ,),
                              ),


                            ],
                          ),
                        ),
                        width: 100,
                        height: 30,

                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          border: BoxBorder.all(
                            color: Colors.white,

                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                          ),
                          child: Row(

                            children: [
                              Icon(Icons.u_turn_left,
                                color: Colors.yellow,
                                size: 10,),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8.0,
                                ),
                                child: Text("Download CV", style: TextStyle(
                                    fontSize:10 ,
                                    color: Colors.white
                                ) ,),
                              ),


                            ],
                          ),
                        ),
                        width: 100,
                        height: 40,

                      ),






                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          border: BoxBorder.all(
                            color: Colors.white,

                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 8.0,
                          ),
                          child: Row(

                            children: [
                              Icon(Icons.email,
                                color: Colors.yellow,
                                size: 10,),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8.0,
                                ),
                                child: Text("Hire Me", style: TextStyle(
                                    fontSize:10 ,
                                    color: Colors.white
                                ) ,),
                              ),


                            ],
                          ),
                        ),
                        width: 100,
                        height: 40,

                      ),


                    ],
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.deepPurple[300],
                      border: BoxBorder.all(
                        color: Colors.white,
                      ),
                      
                      borderRadius: BorderRadius.circular(15) ,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text("12+", style: TextStyle(
                        ),),

                        Text("Projects", style: TextStyle(
                          color: Colors.white,
                        ),),


                      ],
                    ),
                   width: 100,
                    height: 80,

                  ),
                ),


                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      border: BoxBorder.all(
                        color: Colors.white,
                      ),

                      borderRadius: BorderRadius.circular(15) ,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text("4.9+",   style: TextStyle(
                        ),),

                        Text("Rating", style: TextStyle(
                          color: Colors.white,
                        ),),


                      ],
                    ),
                    width: 100,
                    height: 80,

                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      border: BoxBorder.all(
                        color: Colors.white,
                      ),

                      borderRadius: BorderRadius.circular(15) ,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text("30+", style: TextStyle(
                        ),),

                        Text("Clients", style: TextStyle(
                          color: Colors.white,
                        ),),


                      ],
                    ),
                    width: 100,
                    height: 80,

                  ),
                ),
          ],
        ),



        ]
      ),
    )
    );
  }
}
