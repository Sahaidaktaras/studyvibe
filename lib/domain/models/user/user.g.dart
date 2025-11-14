
part of 'user.dart';



_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  name: json['name'] as String,
  picture: json['picture'] as String,
  about: json['about'] as String,
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{'name': instance.name, 'picture': instance.picture};