import 'package:json_annotation/json_annotation.dart';

part 'user_info_store_model.g.dart';

@JsonSerializable()
class UserInfoStoreModel {
  UserInfoStoreModel({required this.accessToken, required this.refreshToken});

  factory UserInfoStoreModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoStoreModelFromJson(json);
  factory UserInfoStoreModel.empty() =>
      UserInfoStoreModel(accessToken: '', refreshToken: '');

  @JsonKey(defaultValue: '')
  final String accessToken;
  @JsonKey(defaultValue: '')
  final String refreshToken;

  UserInfoStoreModel copyWith({String? accessToken, String? refreshToken}) =>
      UserInfoStoreModel(
        accessToken: accessToken ?? this.accessToken,
        refreshToken: refreshToken ?? this.refreshToken,
      );

  Map<String, dynamic> toJson() => _$UserInfoStoreModelToJson(this);
}
