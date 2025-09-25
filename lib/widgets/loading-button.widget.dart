import 'package:flutter/material.dart';

class LoadingButton extends StatelessWidget {
  bool busy = false;
  bool invert = false;
  String text = "";
  VoidCallback func;
  LoadingButton({
    super.key,
    required this.busy,
    required this.invert,
    required this.text,
    required this.func,
  });

  @override
  Widget build(BuildContext context) {
    return busy
        ? Container(
            alignment: Alignment.center,
            height: 50,
            child: CircularProgressIndicator(backgroundColor: Colors.white),
          )
        : Container(
            width: double.infinity,
            margin: EdgeInsets.all(30),
            height: 60,
            decoration: BoxDecoration(
              color: invert
                  ? Theme.of(context).primaryColor
                  : Colors.white.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(50),
            ),
            child: TextButton(
              onPressed: func,
              child: Text(
                text,
                style: TextStyle(
                  color: invert ? Colors.white : Theme.of(context).primaryColor,
                  fontSize: 25,
                  fontFamily: "Big Shoulders Display",
                ),
              ),
            ),
          );
  }
}
