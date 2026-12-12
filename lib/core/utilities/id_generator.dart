import 'package:uuid/uuid.dart';

abstract final class IdGenerator {
  static const Uuid _uuid = Uuid();
  static final RegExp _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  static String newId() => _uuid.v4();

  static bool isValidUuid(String value) => _uuidRegex.hasMatch(value.trim());
}
