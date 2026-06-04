import 'package:flutter/material.dart';

class Practical6 extends StatelessWidget {
  const Practical6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Column(
          children: [
            Container(
              child: Row(
                children: [
                  Icon(
                    Icons.star_border_rounded,
                    color: Colors.yellow,
                    size: 10,
                  ),
                  Text(
                    "Welcome Back",
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ],
              ),
              decoration: BoxDecoration(
                color: Colors.white60,
                borderRadius: BorderRadius.circular(10),
              ),
              height: 30,
              width: 100,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    child: Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    height: 30,
                    width: 50,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Swalahaa Beauty",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
                Text(
                  "Luxury beauty,at your doorstep.",
                  style: TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ],
        ),

        toolbarHeight: 200,
        backgroundColor: Colors.pink,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(0.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.call, color: Colors.pink),
                          Text(
                            "17+",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("Clients"),
                        ],
                      ),
                    ),
                    height: 80,
                    width: 100,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.share_location, color: Colors.pink),
                        Text("7", style: TextStyle(fontWeight: .bold)),
                        Text("Services"),
                      ],
                    ),
                    height: 80,
                    width: 100,
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.star_border_rounded, color: Colors.pink),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("4.9", style: TextStyle(fontWeight: .bold)),
                            Icon(Icons.star),
                          ],
                        ),

                        Text("Rating"),
                      ],
                    ),
                    height: 80,
                    width: 100,
                  ),
                ],
              ),
            ),

            Row(
              children: [
                Text(
                  'Our Services',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Pick what you love"),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.cut_outlined, color: Colors.pink),
                          height: 30,
                          width: 50,
                        ),
                        Text("Hairstyle", style: TextStyle(fontWeight: .bold)),
                        Text("Style & cut"),
                      ],
                    ),
                    height: 80,
                    width: 100,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          child: Icon(
                            Icons.star_rate_outlined,
                            color: Colors.pink,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          height: 30,
                          width: 50,
                        ),
                        Text("Gele/ Duku", style: TextStyle(fontWeight: .bold)),
                        Text("Traditional"),
                      ],
                    ),
                    height: 80,
                    width: 100,
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[300],

                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.face_retouching_natural,
                            color: Colors.pink,
                          ),
                          height: 30,
                          width: 50,
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Facials",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),

                        Text("Skin care"),
                      ],
                    ),
                    height: 80,
                    width: 100,
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[300],

                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.face, color: Colors.pink),
                          height: 30,
                          width: 50,
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Makeup", style: TextStyle(fontWeight: .bold)),
                          ],
                        ),

                        Text("Glam looks"),
                      ],
                    ),
                    height: 80,
                    width: 100,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Text(
                  "Why Swalahaa?",
                  style: TextStyle(fontSize: 25, fontWeight: .bold),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("What sets us apart"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
