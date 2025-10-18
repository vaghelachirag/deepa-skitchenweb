import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  final VoidCallback? onPricingTap;
  final VoidCallback? onScheduleTap;

  const NavBar({super.key, this.onPricingTap, this.onScheduleTap});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool isMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Deepa's Kitchen",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (!isMobile)
                Row(
                  children: [
                    TextButton(
                      onPressed: widget.onPricingTap,
                      child: const Text(
                        "Pricing",
                        style: TextStyle(color: Colors.black87, fontSize: 16),
                      ),
                    ),
                    const SizedBox(width: 20),
                    TextButton(
                      onPressed: widget.onScheduleTap,
                      child: const Text(
                        "Delivery Schedule",
                        style: TextStyle(color: Colors.black87, fontSize: 16),
                      ),
                    ),
                  ],
                )
              else
                // Mobile menu icon
                IconButton(
                  icon: Icon(
                    isMenuOpen ? Icons.close : Icons.menu,
                    color: Colors.green,
                    size: 28,
                  ),
                  onPressed: () {
                    setState(() {
                      isMenuOpen = !isMenuOpen;
                    });
                  },
                ),
            ],
          ),

          // Mobile dropdown menu
          if (isMobile && isMenuOpen)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(thickness: 1),
                ListTile(
                  leading: const Icon(
                    Icons.currency_rupee,
                    color: Colors.green,
                  ),
                  title: const Text("Pricing", style: TextStyle(fontSize: 16)),
                  onTap: () {
                    setState(() => isMenuOpen = false);
                    widget.onPricingTap?.call();
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.delivery_dining,
                    color: Colors.green,
                  ),
                  title: const Text(
                    "Delivery Schedule",
                    style: TextStyle(fontSize: 16),
                  ),
                  onTap: () {
                    setState(() => isMenuOpen = false);
                    widget.onScheduleTap?.call();
                  },
                ),
              ],
            ),
        ],
      ),
    );
  }
}
