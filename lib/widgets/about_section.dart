import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          // 🍱 Left Image Section
          Expanded(
            flex: isMobile ? 0 : 1,
            child: Center(
              child: ClipOval(
                child: Image.asset(
                  "assets/images/roundimage.jpg", // replace with your image
                  width: isMobile ? 280 : 420,
                  height: isMobile ? 280 : 420,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: 40, height: 40),

          // 📝 Right Text Section
          Expanded(
            flex: isMobile ? 0 : 1,
            child: Column(
              crossAxisAlignment: isMobile
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  "Your Trusted Home Made Tiffin",
                  style: TextStyle(
                    color: Colors.red.shade700,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: isMobile ? TextAlign.center : TextAlign.start,
                ),
                const SizedBox(height: 16),
                const Text(
                  "At Premium Tiffin Service, our mission is to bring you the warmth of home-cooked food every day. We specialize in homemade tiffins that are tasty, hygienic, and made with love, just like your mom would prepare them.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Whether you’re a student, a working professional, or a family away from home, our daily tiffin service in Ahmedabad ensures you get nutritious, wholesome meals without compromise.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 24),
                Text(
                  "We are serving Ahmedabad with the best daily tiffins, made fresh every time.",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
