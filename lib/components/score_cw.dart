import 'package:flutter/material.dart';

class CustomWidgetScoreBoard extends StatefulWidget {
  final String title;
  final Color color;
  final ValueChanged<Color> setTeamWin;

  const CustomWidgetScoreBoard({
    super.key,
    required this.title,
    required this.color,
    required this.setTeamWin,
  });

  @override
  State<CustomWidgetScoreBoard> createState() => _CustomWidgetScoreBoardState();
}

class _CustomWidgetScoreBoardState extends State<CustomWidgetScoreBoard> {
  int _count = 0;
  void _incrementcount() {
    setState(() {
      _count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.bodyMedium),
          SizedBox(height: 10),
          Text(
            'Score: $_count',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          ElevatedButton(onPressed: () {
            _incrementcount();
            if (_count >= 21) {
              widget.setTeamWin(widget.color);
            }
          }, child: Text("Increment")),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _count = 0;
              });
            },
            child: Text("Reset Score"),
          ),
        ],
      ),
    );
  }
}
