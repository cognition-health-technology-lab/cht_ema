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
  String get nBackInstructionsTitle => 'Cómo Jugar';

  @override
  String get nBackInstructionsBody =>
      'Verás imágenes, una a la vez. ¿Es esta imagen la MISMA que la anterior?';

  @override
  String get nBackInstructionsDemoTitle => 'Mira cómo funciona';

  @override
  String get nBackInstructionsPrevious => 'Anterior';

  @override
  String get nBackInstructionsNow => 'Ahora';

  @override
  String get nBackInstructionsReminder => 'Responde rápido y con precisión.';

  @override
  String get nBackInstructionsPreviewCaption => 'vista de los botones';

  @override
  String get nBackInstructionsBegin => 'Comenzar Tarea';

  @override
  String get goNoGoDefaultInstructions =>
      'Instrucciones para tarea de Go/No-Go';

  @override
  String get nBackDefaultInstructions => 'Instrucciones para tarea N-Back';

  @override
  String get restMessageMain => 'Descansa';

  @override
  String get endMessageMain => '¡Listo!';
}
