import 'package:flutter/material.dart';

import '../componets/app_text_styles.dart';

class PricingSection extends StatelessWidget {
  PricingSection({super.key});

  final List<PricingItem> pricingItems = [
    PricingItem(
      title: "1 Half Meal Box",
      description:
          "Get a fresh, full-value meal with the best of our daily menu. Ideal when you need one-time access to the best tiffin service near you.",
      price: "Rs 90",
    ),
    PricingItem(
      title: "30 Half Meal Boxes",
      description:
          "Stay worry-free for the whole month. Subscribe to our best tiffin service and enjoy home-cooked meals every day.",
      price: "Rs 2700",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      color: Colors.grey[50],
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      child: Column(
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Text(
            "Choose the Best Tiffin Meal Option for You",
            style: TextStyle(
              color: Colors.red.shade700,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
          const SizedBox(height: 40),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Half-Meal Box",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Each Half-Meal Box includes 1 seasonal vegetable, 4 soft rotis, healthy salad, papad, and pickle – made fresh every day.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  PricingItem(
                    title: "1 Half Meal Box",
                    description:
                        "Get a fresh, full-value meal with the best of our daily menu. Ideal when you need one-time access to the best tiffin service near you.",
                    price: "Rs 90",
                  ),
                  SizedBox(height: 24),
                  PricingItem(
                    title: "30 Half Meal Boxes",
                    description:
                        "Stay worry-free for the whole month. Subscribe to our best tiffin service and enjoy home-cooked meals every day.",
                    price: "Rs 2700",
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 15),
          Divider(color: Colors.grey.shade200, height: 1),
          SizedBox(height: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Full-Meal Box",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Each Full-Meal Box includes 1 seasonal vegetable, 1 kathol, 5 soft rotis, healthy salad, papad, and pickle – made fresh every day.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  PricingItem(
                    title: "1 Full Meal Box",
                    description:
                        "Get a fresh, full-value meal with the best of our daily menu. Ideal when you need one-time access to the best tiffin service near you.",
                    price: "Rs 125",
                  ),
                  SizedBox(height: 24),
                  PricingItem(
                    title: "30 Half Meal Boxes",
                    description:
                        "Stay worry-free for the whole month. Subscribe to our best tiffin service and enjoy home-cooked meals every day.",
                    price: "Rs 3,750",
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget priceList(String title, String hint) {
  return Column(
    children: [
      Text(
        title,
        style: TextStyle(
          color: Colors.red,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        hint,
        style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
      ),
      const SizedBox(height: 30),
      // 🧾 Pricing List
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          PricingItem(
            title: "1 Half Meal Box",
            description:
                "Get a fresh, full-value meal with the best of our daily menu. Ideal when you need one-time access to the best tiffin service near you.",
            price: "Rs 90",
          ),
          SizedBox(height: 24),
          PricingItem(
            title: "30 Half Meal Boxes",
            description:
                "Stay worry-free for the whole month. Subscribe to our best tiffin service and enjoy home-cooked meals every day.",
            price: "Rs 2700",
          ),
        ],
      ),
    ],
  );
}

class PricingItem extends StatelessWidget {
  final String title;
  final String description;
  final String price;

  const PricingItem({
    super.key,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: isMobile
          ? MainAxisAlignment.center
          : MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: isMobile
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.robotoBodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: AppTextStyles.robotoBodyRegular.copyWith(
                  fontWeight: FontWeight.normal,
                  color: Colors.black87,
                  fontSize: 15,
                  height: 1.4,
                ),
                textAlign: isMobile ? TextAlign.center : TextAlign.start,
              ),
            ],
          ),
        ),

        // Right Price Section
        if (!isMobile)
          Expanded(
            flex: 1,
            child: Text(
              price,
              textAlign: TextAlign.right,
              style: AppTextStyles.robotoBodyLarge.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
                fontSize: 18,
              ),
            ),
          ),
        // For Mobile, price below title
        if (isMobile)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              price,
              style: AppTextStyles.robotoBodyLarge.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
                fontSize: 18,
              ),
            ),
          ),
      ],
    );
  }
}
