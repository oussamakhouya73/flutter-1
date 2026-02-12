











/*
/

//

//

//

//
/
/
/
/
//

import 'package:flutter/material.dart';

class MyPractice extends StatefulWidget {
  const MyPractice({super.key});

  @override
  State<MyPractice> createState() => _MyPracticeState();
}

class _MyPracticeState extends State<MyPractice> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text(
            "1 Using Text + Container",
            style: TextStyle(color: Colors.white),
          ),
        ),body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(

              ),
            )
          ],
        ),
      ),
      ),
    );
  }
}

*/

/*

// 1 Using Text + Container
import 'package:flutter/material.dart';

class MyPractice extends StatefulWidget {
  const MyPractice({super.key});

  @override
  State<MyPractice> createState() => _MyPracticeState();
}

class _MyPracticeState extends State<MyPractice> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text(
            "1 Using Text + Container",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Container(
          color: Colors.blue[500],
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Text(
                  "1 Using Text + Container",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
              ),
              Container(
                child: Text(
                  "Description",
                  style: TextStyle(color: Colors.black, fontSize: 10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/
//
//
//
//
/*

// 1 Using Text + Container

import 'package:flutter/material.dart';

class MyPractice extends StatefulWidget {
  const MyPractice({super.key});

  @override
  State<MyPractice> createState() => _MyPracticeState();
}

class _MyPracticeState extends State<MyPractice> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: Text(
            "Using Text + Container",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Container(
          padding: EdgeInsets.all(20),
          //margin: , hadi ma3reftch nkhdem biha
          child: Column(

            children: [
              Container(child: Text("decoration")),
              Center(
                child: Container(

                    child: Text("1 Using Text + Container")),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/
