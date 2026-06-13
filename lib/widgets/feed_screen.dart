import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'post_card.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection("posts")
          .orderBy(
            "createdAt",
            descending: true,
          )
          .snapshots(),
      builder: (context, snapshot) {

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text("No Posts Yet"),
          );
        }

        return ListView.builder(
          itemCount:
              snapshot.data!.docs.length,

          itemBuilder: (context, index) {

            var post =
                snapshot.data!
                    .docs[index]
                    .data();

            return PostCard(
              post: post,
            );
          },
        );
      },
    );
  }
}