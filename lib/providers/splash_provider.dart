import 'package:flutter_riverpod/flutter_riverpod.dart';

// Splash state provider (true = showing splash, false = hide)
final splashProvider = StateProvider<bool>((ref) => true);
