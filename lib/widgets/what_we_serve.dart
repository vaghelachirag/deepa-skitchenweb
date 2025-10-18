import 'package:flutter/material.dart';

import '../componets/app_text_styles.dart';

class WhatWeServeSection extends StatelessWidget {
  const WhatWeServeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    final List<Map<String, String>> meals = [
      {
        "title": "Breakfast",
        "image": "assets/images/breakfast.jpeg",
        "url": "https://www.tiffinboxmess.com/category-plan/Breakfast",
      },
      {
        "title": "Lunch",
        "image": "assets/images/lunch.jpeg",
        "url": "https://www.tiffinboxmess.com/category-plan/Lunch",
      },
      {
        "title": "Dinner",
        "image": "assets/images/dinner.jpg",
        "url": "https://www.tiffinboxmess.com/category-plan/Dinner",
      },
    ];

    return Container(
      color: Color(0xFFfdf4ee),
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 40 : 60,
        horizontal: isMobile ? 20 : 60,
      ),
      child: Column(
        children: [
          Text(
            "What We Serve You",
            style: AppTextStyles.robotoBodyLarge.copyWith(
              color: Colors.black87,
              fontSize: isMobile ? 28 : 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: isMobile ? 20 : 40),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: isMobile ? 20 : 30,
            runSpacing: isMobile ? 20 : 30,
            children: meals.map((meal) {
              return InkWell(
                onTap: () async {},
                child: Container(
                  width: isMobile ? 260 : 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                        child: Image.asset(
                          meal["image"]!,
                          height: isMobile ? 180 : 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        meal["title"]!,
                        style: AppTextStyles.robotoBodyLarge.copyWith(
                          color: Colors.black87,
                          fontSize: isMobile ? 18 : 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
