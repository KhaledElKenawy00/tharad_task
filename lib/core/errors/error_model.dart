// هذا الموديل مصمم ليناسب شكل الـ JSON الذي أرسلته
class ErrorModel {
  final String message; // "message" (m small)
  final dynamic data;
  final String status; // "fail" (String)

  ErrorModel({required this.message, this.data, required this.status});

  factory ErrorModel.fromJson(Map<String, dynamic> jsonData) {
    return ErrorModel(
      // بنقرأ من الـ JSON اللي فيه "message"
      message: jsonData["message"] as String,
      data: jsonData["data"],
      // بنقرأ الـ status كـ String
      status: jsonData["status"] as String,
    );
  }
}
