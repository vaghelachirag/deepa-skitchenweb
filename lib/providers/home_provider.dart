import 'package:flutter_riverpod/flutter_riverpod.dart';

// Mobile menu toggle
final menuProvider = StateProvider<bool>((ref) => false);

// Hero Section text
final heroTextProvider = Provider<String>(
  (ref) => "Fresh homemade tiffin delivered to your doorstep",
);

// Features Section
final featuresProvider = Provider<List<String>>(
  (ref) => [
    "Hygienic home-cooked meals",
    "On-time delivery",
    "Customizable menu",
    "We are using Groundnuts Oils",
  ],
);
