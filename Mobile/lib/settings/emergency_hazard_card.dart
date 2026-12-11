import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safora_app/dashboard/connect_devices.dart';
import '../PROTOTIPE/color.dart';

class EmergencyHazardCard extends StatefulWidget {
  const EmergencyHazardCard({super.key});

  @override
  State<EmergencyHazardCard> createState() => _EmergencyHazardCardState();
}

class _EmergencyHazardCardState extends State<EmergencyHazardCard> {
  bool autoHazard = true;
  double hazardFlashRate = 0;

  @override
  Widget build(BuildContext context) {
    ConnectedDevice provider = Provider.of<ConnectedDevice>(context);
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.warning_rounded),
              SizedBox(width: 15),
              Text(
                'Emergency Hazard',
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
              const Text(
                'Auto Hazard',
                style: TextStyle(fontSize: 16),
              ),
              Switch(
                value: autoHazard,
                onChanged: (v) {
                  setState(() => autoHazard = v);

                  // Ambil provider
                  ConnectedDevice provider =
                  Provider.of<ConnectedDevice>(context, listen: false);

                  // Kirim nilai 1 jika ON, 0 jika OFF
                  provider.sendData("{\"auto_hazard\": ${v ? 1 : 0}}");
                },
              ),
            ],
          ),

          _buildFlashRateSlider(
            title: 'Hazard Flash Rate',
            value: hazardFlashRate,

            onChanged: (value) {
              setState(() {
                hazardFlashRate = value;
              });
            },

            onChangeEnd: (value) {
              provider.sendData(
                  "{\"auto_hazard_level\": ${value.toInt()}}"
              );
            },
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Slider Flash Rate (Low - Medium - High)
  // ─────────────────────────────────────────────
  Widget _buildFlashRateSlider({
    required String title,
    required double value,
    required Function(double) onChanged,
    required Function(double) onChangeEnd,   // ← DITAMBAHKAN
  }) {
    const String minLabel = "Low";
    const String midLabel = "Medium";
    const String maxLabel = "High";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(fontSize: 16)),

        Slider(
          value: value,
          min: 0,
          max: 2,
          divisions: 2,
          onChanged: onChanged,
          onChangeEnd: onChangeEnd,   // ← DITAMBAHKAN
          activeColor: AppColors.navy,
          inactiveColor: AppColors.background,
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(minLabel),
            Text(midLabel),
            Text(maxLabel),
          ],
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // Card Container
  // ─────────────────────────────────────────────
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
