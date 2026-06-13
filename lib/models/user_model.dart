class UserModel {
  final String uid;
  final String username;
  final String email;
  final String profilePic;
  final int postCount;

  UserModel({
    required this.uid,
    required this.username,
    required this.email,
    required this.profilePic,
    required this.postCount,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      username: map['username'],
      email: map['email'],
      profilePic: map['profilePic'],
      postCount: map['postCount'],
    );
  }
}