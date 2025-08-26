import 'package:flutter/material.dart';

class BoardButton extends StatelessWidget {
  String text;
  int index;
  Function onBtnClick;

  BoardButton({
    required this.text,
    required this.index,
    required this.onBtnClick,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            onBtnClick(index);
          },
          child:
              text.isEmpty
                  ? SizedBox()
                  : Image.asset('assets/images/$text.png'),
        ),
      ),
    );
  }
}
