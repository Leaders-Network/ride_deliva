import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive for local storage
  await Hive.initFlutter();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const DriverApp());
}

class DriverApp extends StatelessWidget {
  const DriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
      builder: (context, child) {
        final scaledChild = MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.0),
          ),
          child: child!,
        );

        // Only show the iPhone mockup on Web in debug/profile mode
        if (!kIsWeb || kReleaseMode) {
          return scaledChild;
        }

        const double phoneWidth = 393;
        const double phoneHeight = 852;
        const double totalWidth = phoneWidth + 34;
        const double totalHeight = phoneHeight + 28;

        return Scaffold(
          backgroundColor: Colors.white,
          body: LayoutBuilder(
            builder: (context, constraints) {
              const double verticalMargin = 24;
              const double horizontalMargin = 24;

              final double availHeight = math.max(
                200,
                constraints.maxHeight - verticalMargin,
              );
              final double availWidth = math.max(
                160,
                constraints.maxWidth - horizontalMargin,
              );

              // Fit within both height and width at 100% browser zoom
              final double scale = math.min(
                1.0,
                math.min(availHeight / totalHeight, availWidth / totalWidth),
              );

              return Center(
                child: SizedBox(
                  width: totalWidth * scale,
                  height: totalHeight * scale,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: SizedBox(
                      width: totalWidth,
                      height: totalHeight,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Left side buttons: Silent action button + Volume Up/Down
                          Positioned(
                            left: 0,
                            top: 148,
                            child: Column(
                              children: [
                                _SideButton(height: 22),
                                const SizedBox(height: 18),
                                _SideButton(height: 44),
                                const SizedBox(height: 12),
                                _SideButton(height: 44),
                              ],
                            ),
                          ),

                          // Right side button: Power / Side button
                          Positioned(
                            right: 0,
                            top: 215,
                            child: _SideButton(height: 68),
                          ),

                         // Main iPhone chassis
                          Container(
                            width: phoneWidth + 24,
                            height: phoneHeight + 24,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(56),
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF6E7685),
                                  Color(0xFF2D323B),
                                  Color(0xFF525866),
                                  Color(0xFF1A1D23),
                                ],
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(45),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(43),
                                child: Stack(
                                  children: [
                                    // App screen content
                                    Positioned.fill(child: scaledChild),

                                    // Dynamic Island pill
                                    Positioned(
                                      top: 12,
                                      left: 0,
                                      right: 0,
                                      child: IgnorePointer(
                                        child: Center(
                                          child: Container(
                                            width: 118,
                                            height: 32,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.black,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: const Color(0xFF1D2026),
                                                width: 1,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Container(
                                                  width: 11,
                                                  height: 11,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color:
                                                        const Color(0xFF0E1726),
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xFF243B6B,
                                                      ),
                                                      width: 2,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    // Bottom home indicator bar
                                    Positioned(
                                      bottom: 8,
                                      left: 0,
                                      right: 0,
                                      child: IgnorePointer(
                                        child: Center(
                                          child: Container(
                                            width: 130,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(
                                                alpha: 0.45,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _SideButton extends StatelessWidget {
  final double height;

  const _SideButton({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFF343942),
            Color(0xFF7B8394),
            Color(0xFF282C33),
          ],
        ),
      ),
    );
  }
}



// -------------- main.dart to be restored later before push------------ 

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// import 'core/constants/app_constants.dart';
// import 'core/theme/app_theme.dart';
// import 'presentation/screens/splash/splash_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Hive for local storage
//   await Hive.initFlutter();

//   // Set system UI overlay style
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.light,
//       systemNavigationBarColor: Colors.black,
//       systemNavigationBarIconBrightness: Brightness.light,
//     ),
//   );

//   // Set preferred orientations
//   await SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);

//   runApp(const DriverApp());
// }

// class DriverApp extends StatelessWidget {
//   const DriverApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: AppConstants.appName,
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.darkTheme,
//       home: const SplashScreen(),
//       builder: (context, child) {
//         return MediaQuery(
//           data: MediaQuery.of(context).copyWith(
//             textScaler: const TextScaler.linear(1.0),
//           ),
//           child: child!,
//         );
//       },
//     );
//   }
// }