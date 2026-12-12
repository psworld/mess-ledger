/// Base exception for domain, validation, database, sharing, and backup errors.
class AppException implements Exception {
  const AppException(this.message, {this.code, this.cause});

  final String message;
  final String? code;
  final Object? cause;

  @override
  String toString() => code != null ? 'AppException($code): $message' : 'AppException: $message';
}

class ValidationException extends AppException {
  const ValidationException(super.message, {super.code, super.cause});
}

class DuplicateSubmissionException extends AppException {
  const DuplicateSubmissionException(super.message, {super.code = 'duplicate_submission'});
}

class ImportValidationException extends AppException {
  const ImportValidationException(super.message, {super.code = 'invalid_import', super.cause});
}

class BackupException extends AppException {
  const BackupException(super.message, {super.code = 'backup_error', super.cause});
}

class IntegrityException extends AppException {
  const IntegrityException(super.message, {super.code = 'integrity_error', super.cause});
}
