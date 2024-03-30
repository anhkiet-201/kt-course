import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum Gender {
  @JsonValue('male')
  male,
  @JsonValue('feMale')
  feMale,
  @JsonValue('nonBinary')
  nonBinary,
  @JsonValue('other')
  other,
  @JsonValue('preferNotToSay')
  preferNotToSay;

  String get title => switch (this) {
        male => 'Male',
        feMale => 'Female',
        nonBinary => 'Non-binary',
        other => 'Other',
        preferNotToSay => 'Prefer Not To Say'
      };
}
