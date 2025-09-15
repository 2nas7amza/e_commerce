import 'package:json_annotation/json_annotation.dart';

part 'register_model_request.g.dart';

@JsonSerializable()
class RegisterModelRequest {
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "password")
  final String? password;
  @JsonKey(name: "rePassword")
  final String? rePassword;
  @JsonKey(name: "phone")
  final String? phone;

  RegisterModelRequest ({
    this.name,
    this.email,
    this.password,
    this.rePassword,
    this.phone,
  });

  factory RegisterModelRequest.fromJson(Map<String, dynamic> json) {
    return _$RegisterModelRequestFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$RegisterModelRequestToJson(this);
  }
}


