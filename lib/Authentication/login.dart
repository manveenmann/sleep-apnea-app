// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:project/Authentication/register.dart';
// import 'package:project/Screens/homepage.dart';

// import 'package:project/Model/user.dart';
// import 'package:project/Utils/util.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   bool loading = false;

//   Future<void> login() async {
//     setState(() => loading = true);
//     try {
//       final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );

//       final firebaseUser = credential.user;
//       if (firebaseUser != null) {
//         Util.UID = firebaseUser.uid;

//         // fetch user profile if exists
//         final doc = await FirebaseFirestore.instance
//             .collection("users")
//             .doc(Util.UID)
//             .get();

//         if (doc.exists && doc.data() != null) {
//           Util.user = AppUser.fromMap(doc.data()!);
//         } else {
//           Util.user = AppUser.getAppUserEmptyObject();
//         }

//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const HomePage()),
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(e.message ?? "Login failed")));
//     } finally {
//       setState(() => loading = false);
//     }
//   }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project/Authentication/register.dart';
import 'package:project/Screens/homepage.dart';

import 'package:project/Model/user.dart';
import 'package:project/Utils/util.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;
  bool obscure = true;

  static const Color kPrimary = Color(0xFF001BB7);

  Future<void> login() async {
    FocusScope.of(context).unfocus();
    setState(() => loading = true);
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final firebaseUser = credential.user;
      if (firebaseUser != null) {
        Util.UID = firebaseUser.uid;

        final doc = await FirebaseFirestore.instance
            .collection("users")
            .doc(Util.UID)
            .get();

        if (doc.exists && doc.data() != null) {
          Util.user = AppUser.fromMap(doc.data()!);
        } else {
          Util.user = AppUser.getAppUserEmptyObject();
        }

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message ?? "Login failed")));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter your email to reset password")),
      );
      return;
    }
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password reset email sent")),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Could not send reset email")),
      );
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
                      "LOG IN!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "To proceed",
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
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: _forgotPassword,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.black54,
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text("Forgot Password?"),
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: loading ? null : login,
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
                                  "Log In",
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
                          const Text("Don’t have an account? "),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegisterPage(),
                                ),
                              );
                            },
                            child: const Text(
                              "Create Account",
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
//       appBar: AppBar(title: const Text("Login")),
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
//                 : ElevatedButton(onPressed: login, child: const Text("Login")),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const RegisterPage()),
//                 );
//               },
//               child: const Text("Don’t have an account? Register"),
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

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final FocusNode _emailFocusNode = FocusNode();
//   final FocusNode _passwordFocusNode = FocusNode();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _isEmailFocused = false;
//   bool _isPasswordFocused = false;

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
//   }

//   @override
//   void dispose() {
//     _emailFocusNode.dispose();
//     _passwordFocusNode.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   login() async {
//     String email = _emailController.text.trim();
//     String password = _passwordController.text.trim();

//     if (email.isNotEmpty && password.isNotEmpty) {
//       try {
//         final credential = await FirebaseAuth.instance
//             .signInWithEmailAndPassword(email: email, password: password);
//         print("User signed in with: Email: $email | Password: $password");
//         print("Credential: $credential");
//         print("UID: ${credential.user!.uid}");

//         final docRef = FirebaseFirestore.instance
//             .collection("users")
//             .doc(credential.user!.uid);
//         final doc = await docRef.get();

//         if (doc.exists) {
//           final data = doc.data() as Map<String, dynamic>;
//           Util.user = AppUser.fromMap(data);
//           print("User data fetched: $data");
//           Navigator.of(context).pushReplacementNamed("/home");
//         } else {
//           print("Document does not exist.");
//         }
//       } on FirebaseAuthException catch (e) {
//         if (e.code == 'user-not-found') {
//           print('No user found for that email.');
//         } else if (e.code == 'wrong-password') {
//           print('Wrong password provided for that user.');
//         } else {
//           print('FirebaseAuthException: ${e.message}');
//         }
//       } catch (e) {
//         print('Exception: $e');
//       }
//     } else {
//       print("Missing Details: Email: $email | Password: $password");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SingleChildScrollView(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(
//                   'assets/images/login.png',
//                   height: 400,
//                   width: 700,
//                 ), // Update the path as needed
//                 SizedBox(height: 12),
//                 TextField(
//                   controller: _emailController,
//                   focusNode: _emailFocusNode,
//                   style: TextStyle(color: Colors.white),
//                   decoration: InputDecoration(
//                     prefixIconColor: Colors.white,
//                     labelText: 'E-Mail',
//                     hintText: 'youremail@gmail.com',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.email),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: const Color.fromARGB(255, 58, 243, 33),
//                       ),
//                     ),
//                     labelStyle: TextStyle(
//                       color: _isEmailFocused
//                           ? const Color.fromARGB(255, 58, 243, 33)
//                           : Colors.white,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 TextField(
//                   controller: _passwordController,
//                   focusNode: _passwordFocusNode,
//                   style: TextStyle(color: Colors.white),
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     prefixIconColor: Colors.white,
//                     labelText: 'Password',
//                     border: OutlineInputBorder(),
//                     prefixIcon: Icon(Icons.lock),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: const Color.fromARGB(255, 58, 243, 33),
//                       ),
//                     ),
//                     labelStyle: TextStyle(
//                       color: _isPasswordFocused
//                           ? const Color.fromARGB(255, 58, 243, 33)
//                           : Colors.white,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 32),
//                 ElevatedButton(
//                   onPressed: login,
//                   child: Text('SIGN IN'),
//                   style: ElevatedButton.styleFrom(
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
//                     textStyle: TextStyle(color: Colors.white, fontSize: 20),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
