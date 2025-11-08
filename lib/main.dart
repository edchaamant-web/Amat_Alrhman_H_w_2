import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue[100],
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 125, 194, 250),
          title: Text(
            "User Profile",
            style: TextStyle(
              color: const Color.fromARGB(255, 22, 7, 158),
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.all(20),
                width: double.infinity,
                color: Color.fromARGB(255, 125, 194, 250),
                height: 160,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Padding(padding: EdgeInsetsGeometry.all(7)),
                          CircleAvatar(
                            radius: 65,
                            backgroundImage: Image.asset(
                              "images/001.jpg",
                            ).image,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsGeometry.symmetric(vertical: 25),
                          ),
                          Text(
                            "AM_AN_T",
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 22, 7, 158),
                            ),
                          ),
                          //SizedBox(height: 9),
                          Text(
                            "  Devloper",
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 22, 7, 158),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(25, 5, 25, 5),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(padding: EdgeInsetsGeometry.all(15)),
                        Text(
                          "Name: ",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                        SizedBox(width: 50),
                        Text(
                          "Amat Al-rhman Bajubeer",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      height: 10,
                      indent: 15,
                      endIndent: 15,
                      color: Color.fromARGB(255, 22, 7, 158),
                    ),
                    Row(
                      children: [
                        Padding(padding: EdgeInsetsGeometry.all(15)),
                        Text(
                          "Email: ",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                        SizedBox(width: 50),
                        Text(
                          "hujmmh96_j@gmail.con",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      height: 10,
                      indent: 15,
                      endIndent: 15,
                      color: Color.fromARGB(255, 22, 7, 158),
                    ),
                    Row(
                      children: [
                        Padding(padding: EdgeInsetsGeometry.all(15)),
                        Text(
                          "Phone: ",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                        SizedBox(width: 50),
                        Text(
                          "987654321520",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.all(15),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(0, 40, 0, 0),
                        ),
                        Text(
                          "Skils",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 15, 2, 128),
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(20, 0, 15, 0),
                        ),
                        Text(
                          "Python programming",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(20, 20, 15, 15),
                        ),
                        Text(
                          "Team management",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      height: 15,
                      indent: 15,
                      endIndent: 15,
                      thickness: 10,
                      color: Color.fromARGB(255, 22, 7, 158),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(0, 40, 0, 0),
                        ),
                        Text(
                          "Academic qualifications",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(20, 0, 15, 0),
                        ),
                        Text(
                          "Certificate of Bachelor's degree in IT",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      height: 25,
                      indent: 15,
                      endIndent: 15,
                      thickness: 10,
                      color: Color.fromARGB(255, 22, 7, 158),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(0, 40, 0, 0),
                        ),
                        Text(
                          "Practical qualifications",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(20, 0, 15, 0),
                        ),
                        Text(
                          "Court management pro",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(20, 20, 15, 15),
                        ),
                        Text(
                          "Cinema management pro",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.fromLTRB(20, 20, 15, 15),
                        ),
                        Text(
                          "Game Seek & Hide pro",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 22, 7, 158),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
