import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final Map<String, dynamic> post;

  const PostCard({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          ListTile(
            leading: CircleAvatar(
              backgroundImage:
                  post["profilePic"] != ""
                      ? NetworkImage(
                          post["profilePic"])
                      : null,
              child:
                  post["profilePic"] == ""
                      ? const Icon(
                          Icons.person)
                      : null,
            ),
            title: Text(post["username"]),
          ),

          Image.network(
            post["imageUrl"],
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          Padding(
            padding:
                const EdgeInsets.all(10),
            child: Text(
              post["caption"],
            ),
          ),
        ],
      ),
    );
  }
}