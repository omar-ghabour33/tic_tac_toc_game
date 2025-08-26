import 'package:flutter/material.dart';
import 'package:tic_tac_toc/game_board.dart';
import 'package:tic_tac_toc/xo_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: XoWidget.routeName,
      routes: {
        XoWidget.routeName: (context) => XoWidget(),
        GameBoard.routeName: (context) => GameBoard(),
      },
    );
  }

}