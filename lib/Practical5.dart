import 'package:flutter/material.dart';

class Practical5 extends StatelessWidget {
  const Practical5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Row(
                    children: [
                      Text(
                        "Good Morning",
                        style: TextStyle(color: Colors.white60),
                      ),

                      Row(
                        children: [
                          Container(
                            child: Icon(
                              Icons.waving_hand_sharp,
                              color: Colors.yellow,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Text("Abena Wasti", style: TextStyle(color: Colors.white)),
              ],
            ),

            CircleAvatar(
              backgroundColor: Colors.purple,
              radius: 20,
              child: Text("AJ", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
      drawer: Drawer(child: Column(children: [])),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      child: Text("A"),
                      radius: 20,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        "Weekly Progress",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "2 of 4 tasks done",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: 6,
                        width: 300,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              children: [
                                Container(
                                  child : Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Icon(
                                        Icons.flash_on,
                                        color: Colors.white,
                                        size: 15,
                                      ),
                                      Text(
                                        "2 Pending",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white70,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  height: 22,
                                  width: 100,
                                ),
                              ],
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Icon(
                                      Icons.mark_chat_read,
                                      color: Colors.white,
                                      size: 15,
                                    ),
                                    Text(
                                      "2 Done",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white70,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                height: 22,
                                width: 100,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.blue[900],
              ),
              height: 100,
              width: 440,
            ),
          ),
          Text(
            "Subjects",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(
                child: Icon(
                  Icons.medical_information_outlined,
                  color: Colors.blueAccent,
                ),
                radius: 30,
              ),
              CircleAvatar(
                child: Icon(Icons.pages_outlined, color: Colors.red),
                radius: 30,
              ),
              CircleAvatar(
                child: Icon(Icons.menu_book_sharp, color: Colors.greenAccent),

                radius: 30,
              ),
              CircleAvatar(
                child: Icon(
                  Icons.eleven_mp_outlined,
                  color: Colors.yellowAccent,
                ),
                radius: 30,
              ),
              CircleAvatar(
                child: Icon(Icons.hive_sharp, color: Colors.purpleAccent),
                radius: 30,
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Math", style: TextStyle(color: Colors.white60)),
                Text("Physics", style: TextStyle(color: Colors.white60)),
                Text("Lit", style: TextStyle(color: Colors.white60)),
                Text("Cs", style: TextStyle(color: Colors.white60)),
                Text("History", style: TextStyle(color: Colors.white60)),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 300),
                child: Text(
                  "Assignments",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: BoxBorder.all(color: Colors.blueAccent),
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.black,
                ),
                height: 30,
                width: 80,
                child: Center(
                  child: Text(
                    "See All",
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          child: Icon(Icons.credit_score_rounded),
                          radius: 20,
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                "Mathematics",
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                "Chapter 5-Integrals",
                                style: TextStyle(color: Colors.white),
                              ),

                            ],
                          ),
                        ),
                      ],
                    ),



                    Container(
                      child: Center(
                        child: Text(
                          "Wed",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      alignment: Alignment.topRight,
                      height: 20,
                      width: 40,
                    ),
                  ],
                ),
              ),
              decoration: BoxDecoration(
                border: BoxBorder.all(
                  color: Colors.blueAccent,
                ),
                borderRadius: BorderRadius.circular(20),
                color: Colors.black,
              ),
              height: 80,
              width: 440,
            ),
          ),
        ],
      ),
    );
  }
}
