import 'package:flutter/material.dart';

class MyTrafficAnimated extends StatefulWidget {
  const MyTrafficAnimated({super.key});

  @override
  State<MyTrafficAnimated> createState() => _MyTrafficAnimatedState();
}

class _MyTrafficAnimatedState extends State<MyTrafficAnimated> {
  int _isCurrent = 0;

  void _changeCurrent () {
    setState(() {
      _isCurrent = (_isCurrent + 1) % 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Traffic Light Animattion"),
        backgroundColor: Colors.purpleAccent,
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Container(width: 100, height: 100, color: Colors.green),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(width: 200, height: 400, color: Colors.white),
                Positioned(
                  top: 50,
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 500),
                    opacity: _isCurrent == 0 ? 1.0 : 0.3,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [BoxShadow(color: Colors.red, blurRadius: 20)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 500),
                    opacity: _isCurrent == 1 ? 1.0 : 0.3,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [BoxShadow(color: Colors.yellow, blurRadius: 20)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 50,
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 500),
                    opacity: _isCurrent == 2 ? 1.0 : 0.3,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [BoxShadow(color: Colors.green, blurRadius: 20)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 5,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _changeCurrent();
                      });
                    },
                    child: Text("เปลี่ยนสัญญาณไฟ"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
