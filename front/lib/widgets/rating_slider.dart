import 'package:material_ui/material_ui.dart';

class RatingSlider extends StatelessWidget {
  final int value;
  final Color color;
  final ValueChanged<int> onChanged;

  const RatingSlider({
    super.key,
    required this.value,
    required this.color,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Note : $value / 10',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          value: value.toDouble(),
          min: 1,
          max: 10,
          divisions: 9,
          label: '$value',
          activeColor: color,
          onChanged: (newValue) => onChanged(newValue.round()),
        ),
      ],
    );
  }
}