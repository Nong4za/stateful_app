import 'dart:math';
import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  Color _CurrentColor = const Color.fromARGB(255, 117, 183, 237);
  final List<Color> _colors = [
    const Color.fromARGB(255, 249, 129, 129),
    const Color.fromARGB(255, 174, 236, 176),
    const Color.fromARGB(255, 230, 121, 157),
    const Color.fromARGB(255, 240, 230, 138),
  ];
  final Random _random = Random();

  @override
  void initState(){
    super.initState();
    _CurrentColor = Colors.blue;
  }

  void _changerColor() {
    setState(() {_CurrentColor = _colors[_random.nextInt(_colors.length)];});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changerColor,
      child: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,

        color: _CurrentColor, 
        child: Center(child: Text('Tap me',))),
    );
  }
}
