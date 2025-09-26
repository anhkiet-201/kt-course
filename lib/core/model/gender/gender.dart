// ignore_for_file: depend_on_referenced_packages

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum Gender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female,
  @JsonValue('nonBinary')
  nonBinary,
  @JsonValue('other')
  other,
  @JsonValue('preferNotToSay')
  preferNotToSay;

  String get title => switch (this) {
        male => 'male',
        female => 'female',
        nonBinary => 'non_binary',
        other => 'other',
        preferNotToSay => 'prefer_not_to_say'
      };
}
