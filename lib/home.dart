import 'package:flutter/material.dart';
import 'package:coffee_dash/coffee_prefs.dart';
import 'package:coffee_dash/styled_body_text.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Coffee Id",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.brown[200],
            child: StyledBodyText("How i like my Coffee"),
          ),
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.brown[100],
            child: CoffeePrefs(),
          ),
          Expanded(
              child: Image.asset(
            "assets/img/coffee_bg.jpg",
            fit: BoxFit.fitWidth,
            alignment: Alignment.bottomCenter,
          )),
        ],
      ),
    );
  }
}

// Container(
// color: Colors.orange,
// // width: 200,
// // height: 100,
// padding: const EdgeInsets.all(20),
// margin: const EdgeInsets.fromLTRB(55, 10, 5, 0),
// child: Text("Hello Ninjas !!", style: TextStyle(
// fontStyle: FontStyle.italic,
// decoration: TextDecoration.underline,
// fontSize: 18,
// letterSpacing: 3
// )),
// );
