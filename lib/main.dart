import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          title: Text('Lancée de dés'),
          backgroundColor: Colors.blueGrey[900],
        ),
        body: SaharaVegas(),
      ),
    ),
  );
}

class SaharaVegas extends StatefulWidget {
  @override
  State<SaharaVegas> createState() => _SaharaVegasState();
}

class _SaharaVegasState extends State<SaharaVegas> {
  int btnG = 2;
  int btnD = 2;

  void boutonClique() {
    setState(() {
      btnG = Random().nextInt(6) + 1;
      btnD = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage('images/dLogo.png'),
              height: 100,
            ),
          ],
        ),
        SizedBox(height: 40),
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: boutonClique,
                child: Image(
                  image: AssetImage('images/d$btnG.png'),
                ),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: boutonClique,
                child: Image(
                  image: AssetImage('images/d$btnD.png'),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 40),
        ElevatedButton(
          onPressed: boutonClique,
          child: Text('Rouler'),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(20.0),
            fixedSize: Size(240, 70),
            textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black87,
            side: BorderSide(color: Colors.black87, width: 2),
            shape: StadiumBorder(),
          ),
        ),
      ],
    );
  }
}