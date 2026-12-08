import 'package:flutter/material.dart';

/// Token gerak terpusat mengikuti prinsip rossark-motion-skill:
/// tenang, tanpa teleport, durasi antarmuka <= 300 ms, asimetris, dan hormati reduced motion.
class AppMotion {
  const AppMotion._();

  // Kurva dideklarasikan statis di tingkat kelas agar konsisten dan efisien.
  static const Curve travel = Cubic(0.77, 0.0, 0.175, 1.0);
  static const Curve open = Cubic(0.23, 1.0, 0.32, 1.0);
  static const Curve exit = Cubic(0.4, 0.0, 1.0, 1.0);

  // Durasi antarmuka (<= 300 ms, keluar lebih cepat daripada masuk)
  static const Duration pressDuration = Duration(milliseconds: 120);
  static const Duration stateDuration = Duration(milliseconds: 180);
  static const Duration navGlideDuration = Duration(milliseconds: 240);
  static const Duration tabInDuration = Duration(milliseconds: 240);
  static const Duration tabOutDuration = Duration(milliseconds: 160);
  static const Duration logoRevealDuration = Duration(milliseconds: 280);
  static const Duration numberCountDuration = Duration(milliseconds: 280);

  // Amplitudo gerak yang halus
  static const double pressScale = 0.97;
  static const double enterScale = 0.96;
  static const double tabSlideDx = 0.035;
  static const double pageSlideDx = 0.038;

  /// Mengembalikan true bila pengguna mengaktifkan pengurangan animasi sistem.
  static bool reduceMotion(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// Mengembalikan Duration.zero saat pengurangan animasi aktif.
  static Duration duration(BuildContext context, Duration normal) =>
      reduceMotion(context) ? Duration.zero : normal;
}
