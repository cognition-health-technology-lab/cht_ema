// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'cht_cognition_localization.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ChtCognitionLocalizationEs extends ChtCognitionLocalization {
  ChtCognitionLocalizationEs([String locale = 'es']) : super(locale);

  @override
  String get nBackTaskMatch => 'Parea';

  @override
  String get nBackTaskNonMatch => 'No parea';

  @override
  String get continueButton => 'Continuar';

  @override
  String get goNoGoInstructionsTitle => 'Instrucciones';

  @override
  String get goNoGoDefaultInstructions =>
      'Presiona la pantalla cuando veas verde, pero no la presiones cuando veas rojo.';

  @override
  String get goNoGoStartTaskButton => 'Iniciar tarea';

  @override
  String get nBackDefaultInstructions => 'Instrucciones para tarea N-Back';

  @override
  String get restMessageMain => 'Descansa';

  @override
  String get endMessageMain => '¡Listo!';
}
