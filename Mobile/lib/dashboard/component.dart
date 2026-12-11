import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:safora_app/PROTOTIPE/color.dart';
import 'package:safora_app/dashboard/connect_devices.dart';

class HeadlampIntensitySlider extends StatefulWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const HeadlampIntensitySlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<HeadlampIntensitySlider> createState() =>
      _HeadlampIntensitySliderState();
}

class _HeadlampIntensitySliderState extends State<HeadlampIntensitySlider> {

  bool autoAdjustment = true;
  double headlampHeight = 0;
  double headlampIntensity = 0;
  @override

  Widget build(BuildContext context) {
    ConnectedDevice provider = Provider.of<ConnectedDevice>(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + Switch
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Auto Leveling Headlamp',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                ),
              ),
              Switch(
                value: autoAdjustment,
                onChanged: (v) {
                  setState(() => autoAdjustment = v);

                  // Ambil provider
                  ConnectedDevice provider =
                  Provider.of<ConnectedDevice>(context, listen: false);

                  // Kirim nilai 1 jika ON, 0 jika OFF
                  provider.sendData("{\"auto_leveling\": ${v ? 1 : 0}}");
                },
              ),

            ],
          ),
          const SizedBox(height: 20),

          // Headlamp Height
          // Headlamp Height
          const Text(
            'Headlamp Height',
            style: TextStyle(fontSize: 16, color: AppColors.secondary),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: AppColors.navy,
                        inactiveTrackColor: AppColors.background,
                        thumbColor: AppColors.white,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                        trackHeight: 8.0,
                        overlayColor: AppColors.navy.withOpacity(0.2),
                      ),
                      child: Slider(
                        value: headlampHeight,
                        min: -30,
                        max: 30,
                        divisions: 90,   // biar smooth
                        onChanged: (value) {
                          setState(() {
                            headlampHeight = round(value);
                          });
                        },
                        onChangeEnd: (value) =>
                            provider.sendData("{\"vertical\": ${value.toInt()}}"),
                      ),
                    ),

                    // === LABEL LIMIT ===
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: const [
                    //     Text("-45°", style: TextStyle(color: AppColors.secondary)),
                    //     Text("0°", style: TextStyle(color: AppColors.secondary)),
                    //     Text("+45°", style: TextStyle(color: AppColors.secondary)),
                    //   ],
                    // ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              Text(
                '${headlampHeight.toInt()}°',
                style: const TextStyle(fontSize: 16, color: AppColors.secondary),
              ),
            ],
          ),


          const SizedBox(height: 10),

          // Headlamp Intensity
          const Text(
            'Headlamp Intensity',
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
                    value: headlampIntensity,
                    min: -30,
                    max: 30,
                    onChanged: (value) {
                      setState(() {
                        headlampIntensity = value;
                      });
                    },
                    onChangeEnd: (value) => provider.sendData("{\"horizontal\": ${value.toInt()}}"),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${headlampIntensity.toInt()}°',
                style:
                const TextStyle(fontSize: 16, color: AppColors.secondary),
              ),
            ],
          ),
        ],
      ),
    );


  }
  BoxDecoration _cardDecoration() => BoxDecoration(
    color: AppColors.card,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow.withOpacity(0.1),
        spreadRadius: 2,
        blurRadius: 5,
        offset: const Offset(0, 3),
      ),
    ],
  );
}

class HeadlampConfig extends StatefulWidget {
  const HeadlampConfig({super.key});

  @override
  State<HeadlampConfig> createState() => _HeadlampConfigState();
}

class _HeadlampConfigState extends State<HeadlampConfig> {
  // Variabel konfigurasi
  double headlampHeight = 1;
  double headlampIntensity = 1;
  double turnFlashRate = 1;
  double hazardFlashRate = 1;
  double hazardFlashRate2 = 1;

  bool autoHeadlamp = true;
  bool autoHazard = true;

  Widget _buildSliderWithLabel({
    required String title,
    required String minLabel,
    String? midLabel,
    required String maxLabel,
    required double value,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(fontSize: 16)),

        Slider(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF003366),
          inactiveColor: const Color(0xFFBCCEE0),
          min: 0,
          max: 2,       // 0, 1, 2
          divisions: 2, // hanya 3 posisi
          label: value == 0
              ? minLabel
              : value == 1
              ? (midLabel ?? "")
              : maxLabel,
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(minLabel),
            if (midLabel != null) Text(midLabel!),
            Text(maxLabel),
          ],
        ),
      ],
    );
  }

  Widget _cardContainer({required Widget child}) {
    return Container(
      width: double.infinity,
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

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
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

          // Switch Auto Mode
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('HeadLamp Auto Mode', style: TextStyle(fontSize: 16)),
              Switch(
                value: autoHeadlamp,
                onChanged: (val) {
                  setState(() => autoHeadlamp = val);
                },
              ),
            ],
          ),

          // Slider Headlamp Height
          _buildSliderWithLabel(
            title: 'HeadLamp Height',
            minLabel: 'Low',
            midLabel: 'Medium',
            maxLabel: 'High',
            value: headlampHeight,
            onChanged: (val) {
              setState(() => headlampHeight = val);
            },
          ),

          // Slider Headlamp Intensity
          _buildSliderWithLabel(
            title: 'HeadLamp Intensity',
            minLabel: 'Low',
            midLabel: 'Medium',
            maxLabel: 'High',
            value: headlampIntensity,
            onChanged: (val) {
              setState(() => headlampIntensity = val);
            },
          ),
        ],
      ),
    );
  }
}
