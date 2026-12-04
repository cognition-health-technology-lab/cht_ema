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
  String get goNoGoInstructionsTitle => 'Instructions';

  @override
  String get goNoGoDefaultInstructions =>
      'Press the screen when you see green, but don\'t press when you see red.';

  @override
  String get goNoGoStartTaskButton => 'Start Task';

  @override
  String get nBackDefaultInstructions => 'N-Back task instructions';

  @override
  String get restMessageMain => 'Rest';

  @override
  String get endMessageMain => 'Done!';
}
