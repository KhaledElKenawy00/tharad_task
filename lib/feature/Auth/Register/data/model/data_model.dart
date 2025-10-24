import 'package:api_test/feature/Auth/Register/domain/entity/data_entity.dart';

// !! تصليح: خلينا الأسماء أوضح
class UserDataModel extends UserDataEntity {
  const UserDataModel({
    required super.email,
    required super.image,
    required super.username,
    required super.otp,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> jsonData) {
    return UserDataModel(
      email: jsonData["email"],
      image: jsonData["image"],
      username: jsonData["username"],
      otp: jsonData["otp"], // int
    );
  }

  // !! إضافة: toJson عشان الكاش
  Map<String, dynamic> toJson() {
    return {"email": email, "image": image, "username": username, "otp": otp};
  }
}
