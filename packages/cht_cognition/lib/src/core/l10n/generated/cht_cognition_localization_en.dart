// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'cht_cognition_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ChtCognitionLocalizationEn extends ChtCognitionLocalization {
  ChtCognitionLocalizationEn([String locale = 'en']) : super(locale);

  @override
  String get nBackTaskMatch => 'Match';

  @override
  String get nBackTaskNonMatch => 'No match';

  @override
  String get continueButton => 'Continue';

  @override
  String get nBackInstructionsTitle => 'How to Play';

  @override
  String get nBackInstructionsBody =>
      'You will see pictures, one at a time. Is this picture the SAME as the one just before?';

  @override
  String get nBackInstructionsDemoTitle => 'Watch how it works';

  @override
  String get nBackInstructionsPrevious => 'Previous';

  @override
  String get nBackInstructionsNow => 'Now';

  @override
  String get nBackInstructionsReminder => 'Respond fast and accurately.';

  @override
  String get nBackInstructionsPreviewCaption => 'response buttons preview';

  @override
  String get nBackInstructionsBegin => 'Begin Task';

  @override
  String get goNoGoDefaultInstructions => 'Go/No-Go task instructions';

  @override
  String get nBackDefaultInstructions => 'N-Back task instructions';

  @override
  String get restMessageMain => 'Rest';

  @override
  String get endMessageMain => 'Done!';
}
