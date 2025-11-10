import 'package:freezed_annotation/freezed_annotation.dart';

part 'string_or_int_converter.freezed.dart';

class StringOrIntConverter implements JsonConverter<StringOrInt?, dynamic> {
  const StringOrIntConverter();

  @override
  StringOrInt? fromJson(dynamic json) {
    if (json == null) return null;
    if (json is int) {
      return StringOrInt.intValue(json);
    } else if (json is String) {
      return StringOrInt.stringValue(json);
    } else {
      throw Exception('Invalid type for StringOrInt: $json');
    }
  }

  @override
  dynamic toJson(StringOrInt? object) {
    if (object == null) return null;
    return object.when(
      stringValue: (str) => str,
      intValue: (i) => i,
    );
  }
}

@freezed
abstract class StringOrInt with _$StringOrInt {
  const factory StringOrInt.stringValue(String value) = _StringValue;
  const factory StringOrInt.intValue(int value) = _IntValue;
}
