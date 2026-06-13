import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() =>
      _AddPostScreenState();
}

class _AddPostScreenState
    extends State<AddPostScreen> {

  File? imageFile;

  final captionController =
      TextEditingController();

  bool isLoading = false;

  Future<void> pickImage() async {

    final picker = ImagePicker();

    final image =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {

      setState(() {

        imageFile =
            File(image.path);
      });
    }
  }

  Future<String?> uploadToCloudinary() async {

    if (imageFile == null) return null;

    var request =
        http.MultipartRequest(
      "POST",
      Uri.parse(
        "https://api.cloudinary.com/v1_1/doacpgfsv/image/upload",
      ),
    );

    request.fields["upload_preset"] =
        "mahadev_pjjysn";

    request.files.add(
      await http.MultipartFile
          .fromPath(
        "file",
        imageFile!.path,
      ),
    );

    var response =
        await request.send();

    if (response.statusCode == 200) {

      var responseData =
          await response.stream
              .bytesToString();

      var jsonData =
          jsonDecode(responseData);

      return jsonData["secure_url"];
    }

    return null;
  }

  Future<void> uploadPost() async {

    setState(() {
      isLoading = true;
    });

    String? imageUrl =
        await uploadToCloudinary();

    if (imageUrl == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    String uid =
        FirebaseAuth.instance
            .currentUser!
            .uid;

    var userDoc =
        await FirebaseFirestore
            .instance
            .collection("users")
            .doc(uid)
            .get();

    await FirebaseFirestore
        .instance
        .collection("posts")
        .add({

      "uid": uid,

      "username":
          userDoc["username"],

      "profilePic":
          userDoc["profilePic"],

      "imageUrl": imageUrl,

      "caption":
          captionController.text,

      "createdAt":
          Timestamp.now(),
    });

    await FirebaseFirestore
        .instance
        .collection("users")
        .doc(uid)
        .update({

      "postCount":
          FieldValue.increment(1),
    });

    setState(() {

      isLoading = false;

      imageFile = null;

      captionController.clear();
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content:
            Text("Post Uploaded"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text("Add Post"),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [

            imageFile == null
                ? Container(
                    height: 250,
                    color:
                        Colors.grey[300],
                    child: const Center(
                      child:
                          Text("No Image"),
                    ),
                  )
                : kIsWeb
    ? Image.network(
        imageFile!.path,
        height: 250,
      )
    : Image.file(
        imageFile!,
        height: 250,
      ),
            const SizedBox(
                height: 20),

            ElevatedButton(
              onPressed:
                  pickImage,
              child: const Text(
                "Choose Image",
              ),
            ),

            const SizedBox(
                height: 20),

            TextField(
              controller:
                  captionController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Caption",
              ),
            ),

            const SizedBox(
                height: 20),

            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed:
                        uploadPost,
                    child:
                        const Text(
                      "Upload Post",
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}