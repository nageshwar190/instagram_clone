import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/auth_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String uid =
        FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [

          IconButton(
            icon: const Icon(
              Icons.logout,
            ),
            onPressed: () async {

              await AuthService()
                  .logout();

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const LoginScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: FutureBuilder(
        future: FirebaseFirestore.instance
            .collection("users")
            .doc(uid)
            .get(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          var user =
              snapshot.data!.data()!;

          return Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [

                CircleAvatar(
                  radius: 50,
                  child:
                      user["profilePic"] == ""
                          ? const Icon(
                              Icons.person,
                              size: 50,
                            )
                          : null,
                ),

                const SizedBox(height: 20),

                Text(
                  user["username"],
                  style:
                      const TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                Text(
                  user["email"],
                ),

                const SizedBox(height: 20),

                Text(
                  "Posts : ${user["postCount"]}",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}