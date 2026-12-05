import 'package:flutter/material.dart';

class GamePlayScreen extends StatefulWidget{
  @override
  State<GamePlayScreen> createState() => GamePlayScreenState();
}
class GamePlayScreenState extends State<GamePlayScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("Player 1",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("00:00",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: MediaQuery.heightOf(context) * 0.8
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [Text("Player 2",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                )
                ),
                
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("00:00",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                )
              )
              ])
          ],
        )
      ),
    );
  }
}