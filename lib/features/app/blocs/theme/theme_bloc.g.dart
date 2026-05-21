// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_bloc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ThemeState _$ThemeStateFromJson(Map<String, dynamic> json) => _ThemeState(
  isDarkMode: json['isDarkMode'] as bool? ?? false,
  isFollowSystemMode: json['isFollowSystemMode'] as bool? ?? true,
);

Map<String, dynamic> _$ThemeStateToJson(_ThemeState instance) =>
    <String, dynamic>{
      'isDarkMode': instance.isDarkMode,
      'isFollowSystemMode': instance.isFollowSystemMode,
    };
