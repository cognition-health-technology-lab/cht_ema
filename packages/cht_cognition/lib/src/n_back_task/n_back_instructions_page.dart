import 'dart:async';

import 'package:cht_cognition/src/core/l10n/generated/cht_cognition_localization.dart';
import 'package:flutter/material.dart';

/// Asset path for the real Sol / Nube / Estrella PNGs bundled in
/// lib/src/n_back_task/assets/.
const String _assetPath = 'lib/src/n_back_task/assets/';

/// Instruction screen for the 1-back working-memory task.
///
/// Shows the rule (compare the current image to the one just before) and an
/// animated, looping example that steps through a short stimulus sequence,
/// updating the Previous -> Now comparison and the Match / No Match verdict.
class NBackInstructionsPage extends StatefulWidget {
  final VoidCallback _onFinished;

  const NBackInstructionsPage({
    required VoidCallback onFinished,
    super.key,
  }) : _onFinished = onFinished;

  @override
  State<NBackInstructionsPage> createState() => _NBackInstructionsPageState();
}

class _NBackInstructionsPageState extends State<NBackInstructionsPage> {
  // Stimulus sequence used by the animated demo. Each entry is the asset key
  // for the real Sol / Nube / Estrella PNGs bundled in
  // lib/src/n_back_task/assets/.
  static const _demoSequence = [
    _DemoStep(image: 'Sol'),
    _DemoStep(image: 'Nube'),
    _DemoStep(image: 'Nube'),
    _DemoStep(image: 'Estrella'),
    _DemoStep(image: 'Estrella'),
  ];

  static const _stepMs = 1500;

  int _step = 0;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(milliseconds: _stepMs),
      (_) => setState(() {
        _step = (_step + 1) % _demoSequence.length;
      }),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  _DemoStep get _current => _demoSequence[_step];
  bool get _isFirst => _step == 0;
  _DemoStep? get _previous => _isFirst ? null : _demoSequence[_step - 1];

  bool get _isMatch => !_isFirst && _current.image == _previous!.image;

  String _verdictText(ChtCognitionLocalization loc) {
    if (_isFirst) return loc.nBackTaskMatch == 'Match' ? 'Watch' : 'Mira';
    return _isMatch ? loc.nBackTaskMatch : loc.nBackTaskNonMatch;
  }

  Color _verdictColor() {
    if (_isFirst) return Colors.grey.shade500;
    return _isMatch ? Colors.green.shade700 : Colors.red.shade700;
  }

  @override
  Widget build(BuildContext context) {
    final loc = ChtCognitionLocalization.of(context);
    final verdict = _verdictText(loc);

    return Scaffold(
      appBar: AppBar(title: Text(loc.nBackInstructionsTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                loc.nBackInstructionsBody,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              _DemoBox(
                title: loc.nBackInstructionsDemoTitle,
                previousLabel: loc.nBackInstructionsPrevious,
                nowLabel: loc.nBackInstructionsNow,
                previousImage: _previous?.image,
                currentImage: _current.image,
                verdict: verdict,
                verdictColor: _verdictColor(),
                stepCount: _demoSequence.length,
                step: _step,
              ),
              const SizedBox(height: 14),
              Text(
                loc.nBackInstructionsReminder,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: null,
                      child: Text(loc.nBackTaskNonMatch),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: null,
                      child: Text(loc.nBackTaskMatch),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  loc.nBackInstructionsPreviewCaption,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade500),
                  textAlign: TextAlign.center,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: widget._onFinished,
                  child: Text(loc.nBackInstructionsBegin),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoBox extends StatelessWidget {
  final String title;
  final String previousLabel;
  final String nowLabel;
  final String? previousImage;
  final String currentImage;
  final String verdict;
  final Color verdictColor;
  final int stepCount;
  final int step;

  const _DemoBox({
    required this.title,
    required this.previousLabel,
    required this.nowLabel,
    required this.previousImage,
    required this.currentImage,
    required this.verdict,
    required this.verdictColor,
    required this.stepCount,
    required this.step,
  });

  Widget _slot(String label, String? image, {bool isNow = false}) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 4),
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: isNow
                ? Border.all(color: const Color(0xFF01696F), width: 3)
                : null,
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 3,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: image == null
              ? const SizedBox.shrink()
              : Image.asset(
                  '$_assetPath$image.png',
                  package: 'cht_cognition',
                  fit: BoxFit.contain,
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _slot(previousLabel, previousImage),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF01696F),
                  size: 22,
                ),
              ),
              _slot(nowLabel, currentImage, isNow: true),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: verdictColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              verdict,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: verdictColor,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              stepCount,
              (i) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == step
                      ? const Color(0xFF01696F)
                      : Colors.grey.shade300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoStep {
  final String image;
  const _DemoStep({required this.image});
}
