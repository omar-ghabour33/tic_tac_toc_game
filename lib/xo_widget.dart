import 'package:flutter/material.dart';
import 'game_board.dart';

class XoWidget extends StatelessWidget {
  static const String routeName = 'xo_widget';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images/background.png'))
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Image.asset('assets/images/group.png'),
            SizedBox(height: 6,),
            Text('Pich who goes first?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      color: Colors.white
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed(GameBoard.routeName,
                          arguments: 1
                      );
                    },
                    child: Image.asset('assets/images/x.png',
                      width: 100,
                      height: 100,),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      color: Colors.white
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamed(GameBoard.routeName,
                          arguments: 2
                      );
                    },
                    child: Image.asset('assets/images/o.png',
                      width: 100,
                      height: 100,),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

}