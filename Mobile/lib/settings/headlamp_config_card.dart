import 'package:flutter/material.dart';
import '../PROTOTIPE/color.dart';

class HeadlampConfigCard extends StatefulWidget {
  const HeadlampConfigCard({super.key});

  @override
  State<HeadlampConfigCard> createState() => _HeadlampConfigCardState();
}

class _HeadlampConfigCardState extends State<HeadlampConfigCard> {
  double headlampHeight = 50;
  double headlampIntensity = 50;
  bool autoHeadlamp = true;

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.lightbulb_rounded),
              SizedBox(width: 15),
              Text(
                'HeadLamp Configuration',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003366),
                ),
              ),
            ],
          ),

          const Divider(height: 25, thickness: 1),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('HeadLamp Auto Mode', style: TextStyle(fontSize: 16)),
              Switch(
                value: autoHeadlamp,
                onChanged: (v) => setState(() => autoHeadlamp = v),
              ),
            ],
          ),

          // _buildSliderWithLabel(
          //   title: 'HeadLamp Height',
          //   value: headlampHeight,
          //   onChanged: (v) => setState(() => headlampHeight = v),
          // ),

          const Text(
            'Headlamp Height',
            style: TextStyle(fontSize: 16),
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
                    value: headlampHeight,
                    min: 0,
                    max: 100,
                    onChanged: (value) {
                      setState(() {
                        headlampHeight = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${headlampHeight.toInt()}%',
                style:
                const TextStyle(fontSize: 16, color: AppColors.secondary),
              ),
            ],
          ),

          // _buildSliderWithLabel(
          //   title: 'HeadLamp Intensity',
          //   value: headlampIntensity,
          //   onChanged: (v) => setState(() => headlampIntensity = v),
          // ),

          const Text(
            'Headlamp Intensity',
            style: TextStyle(fontSize: 16),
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
                    value: headlampIntensity,
                    min: 0,
                    max: 100,
                    onChanged: (value) {
                      setState(() {
                        headlampIntensity = value;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${headlampIntensity.toInt()}%',
                style:
                const TextStyle(fontSize: 16, color: AppColors.secondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ─────────────────────────────────────────────
  /// SLIDER 0–100 + Label LOW–MEDIUM–HIGH otomatis
  /// ─────────────────────────────────────────────
  // Widget _buildSliderWithLabel({
  //   required String title,
  //   required double value,
  //   required Function(double) onChanged,
  // }) {
  //   String getLevelLabel(double val) {
  //     if (val < 34) return "Low";
  //     if (val < 67) return "Medium";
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
  //         label: "${value.toInt()}% (${getLevelLabel(value)})",
  //       ),
  //
  //       // Row(
  //       //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       //   children: const [
  //       //     Text("Low"),
  //       //     Text("Medium"),
  //       //     Text("High"),
  //       //   ],
  //       // ),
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
