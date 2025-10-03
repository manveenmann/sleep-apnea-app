// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:project/Authentication/login.dart';
// import 'package:project/Modules/profile.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int selectedIndex = 0;
//   final user = FirebaseAuth.instance.currentUser;

//   // Define pages
//   late final List<Widget> widgets = [
//     HomeScreen(userEmail: user?.email), // 0
//     const HistoryScreen(), // 1
//     const ProfilePage(), // 2
//   ];

//   // Define bottom nav items
//   final List<BottomNavigationBarItem> navBarItems = const [
//     BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//     BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
//     BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//   ];

//   // Logout Function
//   logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginPage()),
//     );
//   }

//   // Handle Item Selection
//   onItemSelected(int index) {
//     setState(() {
//       selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: const Text(
//           "SLEEP APNEA",
//           style: TextStyle(
//             color: Color.fromARGB(255, 211, 112, 222),
//             fontSize: 16,
//           ),
//         ),
//         backgroundColor: Colors.black,
//         actions: [
//           IconButton(
//             onPressed: () {
//               logout(context);
//             },
//             icon: const Icon(Icons.logout),
//           ),
//         ],
//       ),
//       body: Center(child: widgets[selectedIndex]),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         items: navBarItems,
//         currentIndex: selectedIndex,
//         selectedItemColor: const Color.fromARGB(255, 215, 118, 193),
//         unselectedItemColor: Colors.white,
//         onTap: onItemSelected,
//       ),
//     );
//   }
// }

// // Home Screen
// class HomeScreen extends StatelessWidget {
//   final String? userEmail;

//   const HomeScreen({super.key, this.userEmail});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text(
//         "Welcome ${userEmail ?? 'User'}!",
//         style: const TextStyle(fontSize: 20, color: Colors.white),
//       ),
//     );
//   }
// }

// // History Screen
// class HistoryScreen extends StatelessWidget {
//   const HistoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text(
//         "Screen 2: History Page",
//         style: TextStyle(fontSize: 20, color: Colors.white),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project/Authentication/login.dart';
import 'package:project/Modules/profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  final user = FirebaseAuth.instance.currentUser;

  static const Color kPrimary = Color(0xFF001BB7); // Primary dark blue
  static const Color kBackground = Color(0xFFF6F7FB); // Light grey/white bg

  // Define pages
  late final List<Widget> widgets = [
    HomeScreen(userEmail: user?.email), // 0
    const HistoryScreen(), // 1
    const ProfilePage(), // 2
  ];

  // Define bottom nav items
  final List<BottomNavigationBarItem> navBarItems = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];

  // Logout Function
  logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  // Handle Item Selection
  onItemSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text(
          "Sleep Guard",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: kPrimary,
        actions: [
          IconButton(
            onPressed: () {
              logout(context);
            },
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      body: Center(child: widgets[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: navBarItems,
        currentIndex: selectedIndex,
        selectedItemColor: kPrimary,
        unselectedItemColor: Colors.grey,
        onTap: onItemSelected,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}

// Home Screen
class HomeScreen extends StatelessWidget {
  final String? userEmail;

  const HomeScreen({super.key, this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Welcome ${userEmail ?? 'User'}!",
        style: const TextStyle(
          fontSize: 20,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// History Screen
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Screen 2: History Page",
        style: TextStyle(
          fontSize: 20,
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// Profile Screen
