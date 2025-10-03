// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:project/Authentication/login.dart';
// import 'package:project/Screens/homepage.dart';

// import 'package:project/Model/user.dart';
// import 'package:project/Utils/util.dart';

// class RegisterPage extends StatefulWidget {
//   const RegisterPage({super.key});

//   @override
//   State<RegisterPage> createState() => _RegisterPageState();
// }

// class _RegisterPageState extends State<RegisterPage> {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   bool loading = false;

//   Future<void> register() async {
//     setState(() => loading = true);
//     try {
//       final credential = await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(
//             email: emailController.text.trim(),
//             password: passwordController.text.trim(),
//           );

//       final firebaseUser = credential.user;
//       if (firebaseUser != null) {
//         Util.UID = firebaseUser.uid;

//         // create empty profile doc in Firestore
//         final newUser = AppUser.getAppUserEmptyObject();
//         await FirebaseFirestore.instance
//             .collection("users")
//             .doc(Util.UID)
//             .set(newUser.toMap());

//         Util.user = newUser;

//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const HomePage()),
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(e.message ?? "Registration failed")),
//       );
//     } finally {
//       setState(() => loading = false);
//     }
//   }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project/Authentication/login.dart';
import 'package:project/Screens/homepage.dart';

import 'package:project/Model/user.dart';
import 'package:project/Utils/util.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;
  bool obscure = true;

  static const Color kPrimary = Color(0xFF001BB7);

  Future<void> register() async {
    FocusScope.of(context).unfocus();
    setState(() => loading = true);
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      final firebaseUser = credential.user;
      if (firebaseUser != null) {
        Util.UID = firebaseUser.uid;

        // create empty profile doc in Firestore
        final newUser = AppUser.getAppUserEmptyObject();
        await FirebaseFirestore.instance
            .collection("users")
            .doc(Util.UID)
            .set(newUser.toMap());

        Util.user = newUser;

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Registration failed")),
      );
    } finally {
      if (mounted) setState(() => loading = false);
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

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header (no images)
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SizedBox(height: 6),
                    Text(
                      "CREATE ACCOUNT",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Join Sleep Guard",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Card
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
                  child: Column(
                    children: [
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDec(
                          "Email",
                          icon: Icons.email_rounded,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: passwordController,
                        obscureText: obscure,
                        decoration:
                            _inputDec(
                              "Password",
                              icon: Icons.lock_rounded,
                            ).copyWith(
                              suffixIcon: IconButton(
                                onPressed: () =>
                                    setState(() => obscure = !obscure),
                                icon: Icon(
                                  obscure
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                ),
                              ),
                            ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: loading ? null : register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: loading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  "Register",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account? "),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginPage(),
                                ),
                              );
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                color: kPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Register")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             TextField(
//               controller: passwordController,
//               decoration: const InputDecoration(labelText: "Password"),
//               obscureText: true,
//             ),
//             const SizedBox(height: 20),
//             loading
//                 ? const CircularProgressIndicator()
//                 : ElevatedButton(
//                     onPressed: register,
//                     child: const Text("Register"),
//                   ),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const LoginPage()),
//                 );
//               },
//               child: const Text("Already have an account? Login"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:project/Model/user.dart';
// import 'package:project/Utils/util.dart';

// class RegisterPage extends StatefulWidget {
//   const RegisterPage({Key? key}) : super(key: key);

//   @override
//   _RegisterPageState createState() => _RegisterPageState();
// }

// class _RegisterPageState extends State<RegisterPage> {
//   final FocusNode _emailFocusNode = FocusNode();
//   final FocusNode _passwordFocusNode = FocusNode();
//   final FocusNode _nameFocusNode = FocusNode();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _nameController = TextEditingController();
//   bool _isEmailFocused = false;
//   bool _isPasswordFocused = false;
//   bool _isNameFocused = false;

//   @override
//   void initState() {
//     super.initState();
//     _emailFocusNode.addListener(() {
//       setState(() {
//         _isEmailFocused = _emailFocusNode.hasFocus;
//       });
//     });
//     _passwordFocusNode.addListener(() {
//       setState(() {
//         _isPasswordFocused = _passwordFocusNode.hasFocus;
//       });
//     });
//     _nameFocusNode.addListener(() {
//       setState(() {
//         _isNameFocused = _nameFocusNode.hasFocus;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _emailFocusNode.dispose();
//     _passwordFocusNode.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _nameController.dispose();
//     _nameFocusNode.dispose();
//     super.dispose();
//   }

//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   register() async {
//     String name = _nameController.text.trim();
//     String email = _emailController.text.trim();
//     String password = _passwordController.text.trim();

//     if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
//       try {
//         // 1. Create user in Firebase Authentication Module
//         UserCredential credential = await _auth.createUserWithEmailAndPassword(
//           email: email,
//           password: password,
//         );

//         // 2. Get the UID of the newly created user
//         String uid = credential.user!.uid;
//         Util.UID = uid;

//         print("User Created with : Email: $email | Password: $password");
//         print("Credential: $credential");
//         print("UID: $uid");

//         var user = AppUser.getAppUserEmptyObject();
//         user.name = name;
//         user.email = email;

//         Map<String, dynamic> userData = user.toMap();

//         // 4. Use Firebase Firestore to create a new Document in the users collection
//         FirebaseFirestore.instance
//             .collection("users")
//             .doc(uid)
//             .set(userData)
//             .then((value) {
//               Util.user = user;
//               Navigator.of(context).pushReplacementNamed("/home");
//             });
//       } on FirebaseAuthException catch (e) {
//         if (e.code == 'weak-password') {
//           print('The password provided is too weak.');
//         } else if (e.code == 'email-already-in-use') {
//           print('The account already exists for that email.');
//         }
//       } catch (e) {
//         print(e);
//       }
//     } else {
//       print(
//         "Missing Details: Name: $name | Email: $email | Password: $password",
//       );
//     }
//   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: SingleChildScrollView(
// //         child: Center(
// //           child: Padding(
// //             padding: const EdgeInsets.all(16),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 Image.asset(
// //                   'assets/images/register.png',
// //                   height: 350,
// //                   width: 750,
// //                 ),
// //                 const SizedBox(height: 12),
// //                 TextField(
// //                   style: TextStyle(color: Colors.white),
// //                   controller: _nameController,
// //                   focusNode: _nameFocusNode,
// //                   decoration: InputDecoration(
// //                     prefixIconColor: Colors.white,
// //                     labelText: "Name",
// //                     prefixIcon: Icon(Icons.person),
// //                     focusedBorder: OutlineInputBorder(
// //                       borderSide: BorderSide(
// //                         color: const Color.fromARGB(255, 58, 243, 33),
// //                       ),
// //                     ),
// //                     labelStyle: TextStyle(
// //                       color: _isNameFocused
// //                           ? const Color.fromARGB(255, 58, 243, 33)
// //                           : Colors.white,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 TextField(
// //                   style: TextStyle(color: Colors.white),
// //                   controller: _emailController,
// //                   focusNode: _emailFocusNode,
// //                   decoration: InputDecoration(
// //                     prefixIconColor: Colors.white,
// //                     labelText: 'E-Mail',
// //                     hintText: 'youremail@gmail.com',
// //                     border: OutlineInputBorder(),
// //                     prefixIcon: Icon(Icons.email),
// //                     focusedBorder: OutlineInputBorder(
// //                       borderSide: BorderSide(
// //                         color: const Color.fromARGB(255, 58, 243, 33),
// //                       ),
// //                     ),
// //                     labelStyle: TextStyle(
// //                       color: _isEmailFocused
// //                           ? const Color.fromARGB(255, 58, 243, 33)
// //                           : Colors.white,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 TextField(
// //                   style: TextStyle(color: Colors.white),
// //                   controller: _passwordController,
// //                   focusNode: _passwordFocusNode,
// //                   obscureText: true,
// //                   decoration: InputDecoration(
// //                     prefixIconColor: Colors.white,
// //                     labelText: 'Password',
// //                     border: OutlineInputBorder(),
// //                     prefixIcon: Icon(Icons.lock),
// //                     focusedBorder: OutlineInputBorder(
// //                       borderSide: BorderSide(
// //                         color: const Color.fromARGB(255, 58, 243, 33),
// //                       ),
// //                     ),
// //                     labelStyle: TextStyle(
// //                       color: _isPasswordFocused
// //                           ? const Color.fromARGB(255, 58, 243, 33)
// //                           : Colors.white,
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 ElevatedButton(
// //                   onPressed: register,
// //                   child: const Text("SIGN UP"),
// //                   style: ElevatedButton.styleFrom(
// //                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
// //                     textStyle: TextStyle(color: Colors.white, fontSize: 20),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 TextButton(
// //                   onPressed: () {
// //                     Navigator.pushReplacementNamed(context, "/login");
// //                   },
// //                   child: const Text(
// //                     "Existing user? Log in here",
// //                     style: TextStyle(color: Colors.white),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
