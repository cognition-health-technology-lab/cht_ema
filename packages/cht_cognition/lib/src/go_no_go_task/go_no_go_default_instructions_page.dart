import 'package:cht_cognition/src/core/l10n/generated/cht_cognition_localization.dart';
import 'package:flutter/material.dart';

class GoNoGoDefaultInstructionsPage extends StatelessWidget {
  final VoidCallback _onFinished;

  const GoNoGoDefaultInstructionsPage({
    required VoidCallback onFinished,
    super.key,
  }) : _onFinished = onFinished;

  @override
  Widget build(BuildContext context) {
    final localization = ChtCognitionLocalization.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localization.goNoGoInstructionsTitle)),
      body: Padding(
        padding: const EdgeInsets.all(50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Center(
              child: Text(
                localization.goNoGoDefaultInstructions,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _onFinished,
              icon: const Icon(Icons.arrow_forward),
              label: Text(localization.goNoGoStartTaskButton),
            ),
          ],
        ),
      ),
    );
  }
}
