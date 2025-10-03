// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:project/Model/user.dart';
// import 'package:project/Utils/util.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   final formKey = GlobalKey<FormState>();
//   AppUser user = AppUser.getAppUserEmptyObject();

//   @override
//   void initState() {
//     super.initState();

//     // Load cached user if available
//     if (Util.user != null) {
//       user = Util.user!;
//     }

//     // Try to load from Firebase Auth
//     final currentUser = FirebaseAuth.instance.currentUser;
//     if (currentUser != null) {
//       user.email = currentUser.email ?? user.email;
//     }
//   }

//   Future<void> saveUserInFirebaseFirestore() async {
//     formKey.currentState!.save();

//     final currentUser = FirebaseAuth.instance.currentUser;

//     if (currentUser != null) {
//       try {
//         await FirebaseFirestore.instance
//             .collection("users")
//             .doc(currentUser.uid) // ✅ UID always from FirebaseAuth
//             .set(user.toMap(), SetOptions(merge: true));

//         Util.user = user; // cache locally

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Profile saved successfully")),
//         );
//       } catch (e) {
//         print("❌ Error saving profile: $e");
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text("❌ Error saving profile")));
//       }
//     } else {
//       print("❌ No logged-in user.");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("⚠️ Please login to save your profile")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: const Text("Profile"),
//         backgroundColor: const Color.fromARGB(255, 77, 79, 77),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 initialValue: user.name,
//                 style: const TextStyle(color: Colors.white),
//                 decoration: const InputDecoration(
//                   labelText: "Name",
//                   prefixIcon: Icon(Icons.person, color: Colors.white),
//                   border: OutlineInputBorder(),
//                   labelStyle: TextStyle(
//                     color: Color.fromARGB(255, 58, 243, 33),
//                   ),
//                 ),
//                 onSaved: (value) => user.name = value ?? "",
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 initialValue: user.phone,
//                 style: const TextStyle(color: Colors.white),
//                 decoration: const InputDecoration(
//                   labelText: "Phone",
//                   prefixIcon: Icon(Icons.phone, color: Colors.white),
//                   border: OutlineInputBorder(),
//                   labelStyle: TextStyle(
//                     color: Color.fromARGB(255, 58, 243, 33),
//                   ),
//                 ),
//                 onSaved: (value) => user.phone = value ?? "",
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 initialValue: user.email,
//                 style: const TextStyle(color: Colors.white),
//                 decoration: const InputDecoration(
//                   labelText: "Email",
//                   prefixIcon: Icon(Icons.email, color: Colors.white),
//                   border: OutlineInputBorder(),
//                   labelStyle: TextStyle(
//                     color: Color.fromARGB(255, 58, 243, 33),
//                   ),
//                 ),
//                 onSaved: (value) => user.email = value ?? "",
//               ),
//               const SizedBox(height: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text("Gender:", style: TextStyle(color: Colors.white)),
//                   RadioListTile<String>(
//                     title: const Text(
//                       "Male",
//                       style: TextStyle(color: Color.fromARGB(255, 58, 243, 33)),
//                     ),
//                     value: "Male",
//                     groupValue: user.gender,
//                     onChanged: (value) {
//                       setState(() => user.gender = value ?? "");
//                     },
//                   ),
//                   RadioListTile<String>(
//                     title: const Text(
//                       "Female",
//                       style: TextStyle(color: Color.fromARGB(255, 58, 243, 33)),
//                     ),
//                     value: "Female",
//                     groupValue: user.gender,
//                     onChanged: (value) {
//                       setState(() => user.gender = value ?? "");
//                     },
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: saveUserInFirebaseFirestore,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   foregroundColor: Colors.black,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 40,
//                     vertical: 12,
//                   ),
//                 ),
//                 child: const Text("Save Profile"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project/Model/user.dart';
import 'package:project/Utils/util.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final formKey = GlobalKey<FormState>();
  AppUser user = AppUser.getAppUserEmptyObject();

  static const Color kPrimary = Color(0xFF001BB7);

  @override
  void initState() {
    super.initState();

    // Load cached user if available
    if (Util.user != null) {
      user = Util.user!;
    }

    // Load email from Firebase Auth if present
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      user.email = currentUser.email ?? user.email;
    }
  }

  InputDecoration _inputDec(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: kPrimary, width: 1.4),
      ),
    );
  }

  Future<void> saveUserInFirebaseFirestore() async {
    formKey.currentState!.save();

    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser != null) {
      try {
        await FirebaseFirestore.instance
            .collection("users")
            .doc(currentUser.uid) // ✅ UID always from FirebaseAuth
            .set(user.toMap(), SetOptions(merge: true));

        Util.user = user; // cache locally

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Profile saved successfully")),
        );
      } catch (e) {
        // ignore: avoid_print
        print("❌ Error saving profile: $e");
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("❌ Error saving profile")));
      }
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Please login to save your profile")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER (no images)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 28,
                ),
                decoration: const BoxDecoration(
                  color: kPrimary,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                child: Row(
                  children: const [
                    Text(
                      "Profile",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),

              // CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  transform: Matrix4.translationValues(0, -24, 0),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F1F6),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 18,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          initialValue: user.name,
                          decoration: _inputDec(
                            "Name",
                            icon: Icons.person_rounded,
                          ),
                          onSaved: (value) => user.name = value ?? "",
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          initialValue: user.phone,
                          keyboardType: TextInputType.phone,
                          decoration: _inputDec(
                            "Phone",
                            icon: Icons.phone_rounded,
                          ),
                          onSaved: (value) => user.phone = value ?? "",
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          initialValue: user.email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _inputDec(
                            "Email",
                            icon: Icons.email_rounded,
                          ),
                          onSaved: (value) => user.email = value ?? "",
                        ),
                        const SizedBox(height: 18),

                        // Gender
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Gender",
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              RadioListTile<String>(
                                title: const Text("Male"),
                                activeColor: kPrimary,
                                value: "Male",
                                groupValue: user.gender,
                                onChanged: (value) {
                                  setState(() => user.gender = value ?? "");
                                },
                              ),
                              const Divider(height: 1),
                              RadioListTile<String>(
                                title: const Text("Female"),
                                activeColor: kPrimary,
                                value: "Female",
                                groupValue: user.gender,
                                onChanged: (value) {
                                  setState(() => user.gender = value ?? "");
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: saveUserInFirebaseFirestore,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kPrimary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              "Save Profile",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
