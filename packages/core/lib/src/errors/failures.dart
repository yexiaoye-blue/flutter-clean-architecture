// ignore_for_file: public_member_api_docs

/// Failure base class
sealed class Failure {
  const Failure();
}

/// An Failure has occurred to ADD something.
final class AddFailure extends Failure {
  const AddFailure();
}

/// An Failure has occurred to DELETE something.
class DeleteFailure extends Failure {
  const DeleteFailure();
}

/// An Failure has occurred to EDIT something
class EditFailure extends Failure {
  const EditFailure();
}

/// An Failure has occurred to GET something.
class GetFailure extends Failure {
  const GetFailure();
}

/// Something already exists Failure
class AlreadyExistsFailure extends Failure {
  const AlreadyExistsFailure();
}

/// Something not exists Failure
class NotExistsFailure extends Failure {
  const NotExistsFailure();
}

/// Something not found Failure
class NotFoundFailure extends Failure {
  const NotFoundFailure();
}

/// Unexpected Failure
/// Try to use explicit failures instead of using this failure.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure();
}

/// Network Failure
class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// Http PermissionDenied or business permission denied
class PermissionDeniedFailure extends Failure {
  const PermissionDeniedFailure();
}

class InvalidArgumentsFailure extends Failure {
  const InvalidArgumentsFailure();
}
