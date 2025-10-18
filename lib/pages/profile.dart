import 'package:flutter/material.dart';
import '../components/profile_cw.dart';

// class MyProfileCard extends StatelessWidget {
//   const MyProfileCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Profile Card"), centerTitle: true, backgroundColor: Colors.white,),
//       backgroundColor: Colors.white,
//       body: Center(
//         child: MyProfileCustomWidget(
//           imageURL:
//               "https://thvnext.bing.com/th/id/OIP.V2a0YDDToy6hpnDJtN3nmQHaEK?w=302&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3&ucfimg=1",
//           name: "Thanyawut Keeratiisariyakul",
//           position: "Programmer",
//           email: "keeratiisariyak_t@silpakorn.edu",
//           phone: "092492****",
//         ),
//       ),
//     );
//   }
// }

class MyProfileCard extends StatefulWidget {
  final Function switchMode;

  const MyProfileCard({super.key, required this.switchMode});

  @override
  State<MyProfileCard> createState() => _MyProfileCardState();
}

class _MyProfileCardState extends State<MyProfileCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Card"),
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              setState(() {
              });
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: MyProfileCustomWidget(
          imageURL:
              "https://thvnext.bing.com/th/id/OIP.V2a0YDDToy6hpnDJtN3nmQHaEK?w=302&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3&ucfimg=1",
          name: "Thanyawut Keeratiisariyakul",
          position: "Programmer",
          email: "keeratiisariyak_t@silpakorn.edu",
          phone: "092492****",
        ),
      ),
    );
  }
}
