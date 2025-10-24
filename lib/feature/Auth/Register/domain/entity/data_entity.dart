// !! تصليح: خلينا الأسماء أوضح وضفنا Equatable (زي ما اتفقنا)
import 'package:equatable/equatable.dart';

class UserDataEntity extends Equatable {
  final String email;
  final String image;
  final String username;
  // !! تصليح: الـ JSON بتاعك كان int مش String
  final int otp;

  const UserDataEntity({
    required this.email,
    required this.image,
    required this.username,
    required this.otp,
  });

  @override
  List<Object?> get props => [email, image, username, otp];
}
