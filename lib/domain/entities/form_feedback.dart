enum FormErrorType { none, incompleteExtension, incompleteFlexion, elbowDrift }

class FormFeedback {
  final FormErrorType errorType;
  final String message;

  const FormFeedback({
    required this.errorType,
    required this.message,
  });

  static const FormFeedback none = FormFeedback(
    errorType: FormErrorType.none,
    message: 'Good Form',
  );
}