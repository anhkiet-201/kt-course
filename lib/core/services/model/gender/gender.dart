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
        male => 'Male',
        female => 'Female',
        nonBinary => 'Non-binary',
        other => 'Other',
        preferNotToSay => 'Prefer Not To Say'
      };
}
