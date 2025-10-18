import 'package:flutter/material.dart';

import '../componets/app_text_styles.dart';
import '../componets/uttils.dart';

class ScheduleDeliverySection extends StatelessWidget {
  const ScheduleDeliverySection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          // Left Side Content
          Expanded(
            flex: isMobile ? 0 : 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  Text(
                    "Schedule a Delivery",
                    textAlign: isMobile ? TextAlign.center : TextAlign.left,
                    style: AppTextStyles.robotoBodyLarge.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.red[600],
                      fontSize: 32,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Order Homemade Food from Deepa’s Kitchen –\nLunch & Dinner Available",
                    style: AppTextStyles.robotoBodyRegular.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Prefer to speak with us directly? We’re happy to help you schedule your food delivery or pickup. Whether you’re placing a one-time order or subscribing for the month, we’re just a message away.",
                    style: AppTextStyles.robotoBodyRegular.copyWith(
                      fontWeight: FontWeight.normal,
                      color: Colors.black87,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      Utils.openWp();
                    },
                    icon: Icon(Icons.message),
                    label: const Text("Message us on WhatsApp"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    "Deepa’s Kitchen",
                    style: AppTextStyles.robotoBodyRegular.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Vejalpur, Ahmedabad, 380051",
                    style: AppTextStyles.robotoBodyRegular.copyWith(
                      fontWeight: FontWeight.normal,
                      color: Colors.black87,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: isMobile ? 0 : 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: isMobile ? 1.2 : 1.8,
                  child: Image.asset("assets/images/map_location.png"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
