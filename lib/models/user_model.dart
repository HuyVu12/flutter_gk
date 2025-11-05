class UserModel {
  String username = "";
  String email = "";
  String password = "";
  String imageUrl = "";

  UserModel({
    required this.username,
    required this.email,
    required this.password,
    required this.imageUrl,
  });
  factory UserModel.fromDocs({required Map<String, dynamic> docs}) {
    return UserModel(
      username: docs['username'],
      email: docs['email'],
      password: docs['password'],
      imageUrl: docs['image_url'],
    );
  }
}
