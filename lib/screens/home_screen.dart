import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../componets/app_text_styles.dart';
import '../componets/uttils.dart';
import '../providers/home_provider.dart';
import '../widgets/navbar.dart';
import '../widgets/pricing_section.dart';
import '../widgets/schedule_delivery_section.dart';
import '../widgets/what_we_serve.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _pricingKey = GlobalKey();
  final GlobalKey _scheduleKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final heroText = ref.watch(heroTextProvider);
    final features = ref.watch(featuresProvider);
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            NavBar(
              onPricingTap: () => _scrollToSection(_pricingKey),
              onScheduleTap: () => _scrollToSection(_scheduleKey),
            ),
            const HeroSection(),
            const WhatWeServeSection(),
            keypoint(features),
            PricingSection(key: _pricingKey),
            ScheduleDeliverySection(key: _scheduleKey),
            footerCopyRight(),
          ],
        ),
      ),
    );
  }
}

Widget footerCopyRight() {
  return Container(
    color: Colors.green.shade700,
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    child: const Center(
      child: Text(
        "© 2025 Deepa's Kitchen | All Rights Reserved",
        style: TextStyle(color: Colors.white70, fontSize: 14),
      ),
    ),
  );
}

Widget keypoint(List<String> features) {
  return Container(
    color: Colors.grey[50],
    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
    child: Wrap(
      spacing: 30,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: features
          .map(
            (f) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 220,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  f,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.robotoBodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    fontSize: 16,
                    height: 1.3,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    ),
  );
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.shade600, Colors.green.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: isMobile ? 40 : 60,
      ),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          // Text Section
          Expanded(
            flex: isMobile ? 0 : 1,
            child: Column(
              crossAxisAlignment: isMobile
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  "Healthy Homemade Meals\nDelivered Fresh Daily",
                  textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  style: AppTextStyles.robotoBodyLarge.copyWith(
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    fontSize: isMobile ? 26 : 38,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Craving ‘Ghar Ka Khana’? Enjoy freshly cooked, hygienic meals\nfrom Premium Tiffin – made with love and care every day.",
                  textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  style: AppTextStyles.robotoBodyRegular.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.9),
                    fontSize: isMobile ? 16 : 18,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () async {
                    Utils.openWp();
                  },
                  icon: const Icon(
                    Icons.restaurant_menu,
                    color: Colors.black87,
                    size: 20,
                  ),
                  label: const Text(
                    "TRY OUR TIFFIN NOW",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: isMobile
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: _makePhoneCall,
                      child: Row(
                        children: const [
                          Icon(Icons.phone, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text(
                            "Call Us: +91 7878934042",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 40, height: 40),
          // Image Section
          Expanded(
            flex: isMobile ? 0 : 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/images/backgroundimage.jpg",
                fit: BoxFit.cover,
                width: double.infinity,
                height: isMobile ? 260 : 420,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _makePhoneCall() async {
    const phone = "tel:+917878934042";
    final phoneUrl = Uri.parse(phone);

    if (await canLaunchUrl(phoneUrl)) {
      await launchUrl(phoneUrl, mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch phone call";
    }
  }
}
