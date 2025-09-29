import 'package:flutter/material.dart';

class TipSlider extends StatelessWidget {
  final double tipPercentage;
  final ValueChanged<double> onTipChanged;

  const TipSlider({
    super.key,
    required this.tipPercentage,
    required this.onTipChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text("${(tipPercentage * 100).round()}%"),

        Slider(
          value: tipPercentage,
          onChanged: onTipChanged,
          max: 0.5,
          divisions: 10,
        )

      ],
    );
  }
}

