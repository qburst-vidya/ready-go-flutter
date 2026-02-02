import 'package:flutter/material.dart';

class ColorTweenExample extends StatefulWidget {
  @override
  _ColorTweenExampleState createState() => _ColorTweenExampleState();
}

class _ColorTweenExampleState extends State<ColorTweenExample> {
  bool _isToggled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color Tween Animation')),
      body: Center(
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(
            begin: Colors.blue,
            end: _isToggled ? Colors.red : Colors.blue,
          ),
          duration: Duration(seconds: 1),
          builder: (context, color, child) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _isToggled = !_isToggled;
                });
              },
              child: Container(
                width: 200,
                height: 200,
                color: color,
                alignment: Alignment.center,
                child: Text(
                  'Tap Me',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
