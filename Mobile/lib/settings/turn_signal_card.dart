import 'package:flutter/material.dart';
import '../PROTOTIPE/color.dart';

class TurnSignalConfigCard extends StatefulWidget {
  const TurnSignalConfigCard({super.key});

  @override
  State<TurnSignalConfigCard> createState() => _TurnSignalConfigCardState();
}

class _TurnSignalConfigCardState extends State<TurnSignalConfigCard> {
  double turnFlashRate = 50;
  double hazardFlashRate = 50;

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.compare_arrows_rounded),
              SizedBox(width: 15),
              Text(
                'Turn Signal Configuration',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003366),
                ),
              ),
            ],
          ),

          const Divider(height: 25, thickness: 1),

          // Turn flash slider
          // _buildSliderWithLabel(
          //   title: 'Turn Flash Rate',
          //   value: turnFlashRate,
          //   onChanged: (v) => setState(() => turnFlashRate = v),
          // ),

          const Text(
            'Turn Flash rate',
            style: TextStyle(fontSize: 16, color: AppColors.secondary),
          ),
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.navy,
                    inactiveTrackColor: AppColors.background,
                    thumbColor: AppColors.white,
                    thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 10),
                    trackHeight: 8.0,
                    overlayColor:
                    AppColors.navy.withOpacity(0.2),
                  ),
                  child: Slider(
                    value: turnFlashRate,
                    min: 0,
                    max: 100,
                    onChanged: (value) {
                      setState(() {
                        turnFlashRate = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${turnFlashRate.toInt()}%',
                style:
                const TextStyle(fontSize: 16, color: AppColors.secondary),
              ),
            ],
          ),

          // // Hazard flash slider
          // _buildSliderWithLabel(
          //   title: 'Hazard Flash Rate',
          //   value: hazardFlashRate,
          //   onChanged: (v) => setState(() => hazardFlashRate = v),
          // ),

          const Text(
            'Hazard Flash Rate',
            style: TextStyle(fontSize: 16, color: AppColors.secondary),
          ),

          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.navy,
                    inactiveTrackColor: AppColors.background,
                    thumbColor: AppColors.white,
                    thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 10),
                    trackHeight: 8.0,
                    overlayColor:
                    AppColors.navy.withOpacity(0.2),
                  ),
                  child: Slider(
                    value: hazardFlashRate,
                    min: 0,
                    max: 100,
                    onChanged: (value) {
                      setState(() {
                        hazardFlashRate = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${hazardFlashRate.toInt()}%',
                style:
                const TextStyle(fontSize: 16, color: AppColors.secondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Slider 0–100 + Label otomatis
  // Widget _buildSliderWithLabel({
  //   required String title,
  //   required double value,
  //   required Function(double) onChanged,
  // }) {
  //   String getLabel(double v) {
  //     if (v < 34) return "Low";
  //     if (v < 67) return "Medium";
  //     return "High";
  //   }
  //
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const SizedBox(height: 10),
  //       Text(title, style: const TextStyle(fontSize: 16)),
  //
  //       Slider(
  //         value: value,
  //         min: 0,
  //         max: 100,
  //         divisions: 100,
  //         onChanged: onChanged,
  //         activeColor: AppColors.navy,
  //         inactiveColor: AppColors.background,
  //         label: "${value.toInt()}% (${getLabel(value)})",
  //       ),

        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: const [
        //     Text("Low"),
        //     Text("Medium"),
        //     Text("High"),
        //   ],
        // ),
  //     ],
  //   );
  // }

  Widget _cardContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}
