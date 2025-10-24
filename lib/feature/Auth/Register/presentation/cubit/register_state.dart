import 'package:api_test/feature/Auth/Register/domain/entity/user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class RegisterState extends Equatable {
  const RegisterState();

  @override
  List<Object> get props => [];
}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

// حالة النجاح: بنبعت الـ Entity الكامل للـ UI
class RegisterSuccess extends RegisterState {
  final UserEntity userEntity;

  const RegisterSuccess({required this.userEntity});

  @override
  List<Object> get props => [userEntity];
}

// حالة الفشل: بنبعت رسالة الخطأ
class RegisterFailure extends RegisterState {
  final String errorMessage;

  const RegisterFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
