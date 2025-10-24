import 'package:api_test/feature/Auth/Register/data/model/data_model.dart';
import 'package:api_test/feature/Auth/Register/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.message,
    required super.status,
    required super.data,
  });

  factory UserModel.fromJson(Map<String, dynamic> jsonData) {
    return UserModel(
      // !! تصليح: بنقرأ الـ data من جوه "data"
      data: UserDataModel.fromJson(jsonData["data"]),
      message: jsonData["message"],
      status: jsonData["status"],
    );
  }

  // !! إضافة: toJson عشان الكاش
  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "status": status,
      // لازم نحول الـ data (Model) لـ JSON برضه
      "data": (data as UserDataModel).toJson(),
    };
  }
}
