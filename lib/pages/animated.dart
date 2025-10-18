import 'package:flutter/material.dart';

class MyAnimated extends StatefulWidget {
  const MyAnimated({super.key});

  @override
  State<MyAnimated> createState() => _MyAnimatedState();
}

class _MyAnimatedState extends State<MyAnimated> {
  double _size = 100;
  Color _color = Colors.red;
  double _opacity = 0;
  bool _isLeft = false;
  double _padding = 10;
  bool _isFirst = true;

  void _moveBox() {
    setState(() {
      _isLeft = !_isLeft;
    });
  }

  void _switchWidget() {
    setState(() {
      _isFirst = !_isFirst;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========= AnimatedContainer ===========
      // body: Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       AnimatedContainer(
      //         duration: Duration(milliseconds: 300),
      //         height: _size,
      //         width: _size,
      //         color: _color,
      //       ),
      //       SizedBox(height: 20),
      //       AnimatedOpacity(
      //         opacity: _opacity,
      //         duration: Duration(milliseconds: 400),
      //         child: Text("HI CPSU!", style: TextStyle(fontSize: 20)),
      //       ),
      //       SizedBox(height: 20),
      //       ElevatedButton(
      //         onPressed: () {
      //           setState(() {
      //             _size = _size == 100 ? 150 : 100;
      //             _color = _color == Colors.red ? Colors.blue : Colors.red;
      //             _opacity = _opacity == 0 ? 1 : 0;
      //           });
      //         },
      //         child: Text("Animated Box"),
      //       ),
      //     ],
      //   ),
      // ),

      // ========= AnimatedAlign ===========
      // body: Stack(
      //   alignment: Alignment.center,
      //   children: [
      //     AnimatedAlign(
      //       alignment: _isLeft ? Alignment.centerLeft : Alignment.centerRight,
      //       duration: Duration(milliseconds: 500),
      //       child: Container(height: 100, width: 100, color: Colors.red),
      //     ),

      //     ElevatedButton(
      //       onPressed: () {
      //         setState(() {
      //           _isLeft = !_isLeft;
      //         });
      //       },
      //       child: Text("Move Box"),
      //     ),
      //   ],
      // ),

      // ========= AnimatedPadding ===========
      // body: Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       AnimatedPadding(
      //         duration: Duration(milliseconds: 500),
      //         padding: EdgeInsetsGeometry.all(_padding),
      //         child: AnimatedContainer(
      //           duration: Duration(milliseconds: 500),
      //           height: _size,
      //           width: _size,
      //           color: _color,
      //         ),
      //       ),
      //       SizedBox(height: 20),
      //       ElevatedButton(
      //         onPressed: () {
      //           setState(() {
      //             _size = _size == 100 ? 150 : 100;
      //             _color = _color == Colors.red ? Colors.amber : Colors.red;
      //             _opacity = _opacity == 0 ? 1 : 0;
      //             _padding = _padding == 10 ? 50 : 10;
      //           });
      //         },
      //         child: Text("Animated Box"),
      //       ),
      //     ],
      //   ),
      // ),

      // ========= AnimatedPositioned ===========
      // body: Center(
      //   child: Stack(
      //     children: [
      //       AnimatedPositioned(
      //         duration: Duration(milliseconds: 500),
      //         left: _isLeft ? 20 : 200,
      //         top: 100,
      //         child: Container(width: 100, height: 100, color: Colors.purple),
      //       ),
      //       Center(
      //         child: ElevatedButton(onPressed: () {
      //           _moveBox();
      //         }, child: Text("Move Box")),
      //       )
      //     ],
      //   ),
      // ),

      // ========= AnimatedSwitcher ===========
      body: Center(
        child: Column(
          children: [
            AnimatedSwitcher(
              duration: Duration(milliseconds: 500),
              child: _isFirst
                  ? Container(
                      key: ValueKey(1),
                      width: 100,
                      height: 100,
                      color: Colors.orange,
                    )
                  : Container(
                      key: ValueKey(2),
                      width: 100,
                      height: 100,
                      color: Colors.blue,
                    ),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {
              setState(() {
                _switchWidget();
              });
            }, child: Text("Switch Widget"))
          ],
        ),
      ),
    );
  }
}
