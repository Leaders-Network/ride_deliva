import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/theme/app_colors.dart';
import '../home/home_screen.dart';

enum PermissionType { location, notifications, camera }

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  bool _isLoading = false;
  
  // Track permission states
  bool _locationEnabled = false;
  bool _notificationsEnabled = false;
  bool _cameraEnabled = false;

  final List<PermissionInfo> _permissions = [
    PermissionInfo(
      type: PermissionType.location,
      icon: Icons.location_on_outlined,
      title: 'Location',
      description: 'For pickup and delivery',
      permission: Permission.locationWhenInUse,
    ),
    PermissionInfo(
      type: PermissionType.notifications,
      icon: Icons.notifications_outlined,
      title: 'Notifications',
      description: 'For ride and delivery updates',
      permission: Permission.notification,
    ),
    PermissionInfo(
      type: PermissionType.camera,
      icon: Icons.camera_alt_outlined,
      title: 'Camera',
      description: 'For document and package scanning',
      permission: Permission.camera,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final locationStatus = await Permission.locationWhenInUse.status;
    final notificationStatus = await Permission.notification.status;
    final cameraStatus = await Permission.camera.status;

    setState(() {
      _locationEnabled = locationStatus.isGranted;
      _notificationsEnabled = notificationStatus.isGranted;
      _cameraEnabled = cameraStatus.isGranted;
    });
  }

  Future<void> _requestPermission(PermissionType type) async {
    PermissionStatus status;

    switch (type) {
      case PermissionType.location:
        status = await Permission.locationWhenInUse.request();
        setState(() => _locationEnabled = status.isGranted);
        break;
      case PermissionType.notifications:
        status = await Permission.notification.request();
        setState(() => _notificationsEnabled = status.isGranted);
        break;
      case PermissionType.camera:
        status = await Permission.camera.request();
        setState(() => _cameraEnabled = status.isGranted);
        break;
    }

    if (status.isPermanentlyDenied) {
      _showSettingsDialog(type);
    }
  }

  void _showSettingsDialog(PermissionType type) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1F3A),
        title: const Text(
          'Permission Required',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'This permission has been permanently denied. Please enable it in app settings.',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }

  bool _isPermissionEnabled(PermissionType type) {
    switch (type) {
      case PermissionType.location:
        return _locationEnabled;
      case PermissionType.notifications:
        return _notificationsEnabled;
      case PermissionType.camera:
        return _cameraEnabled;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: SafeArea(
        child: Column(
          children: [
              // Skip button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _navigateToHome,
                      child: Text(
                        'Not Now',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // Icon
                    Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryBlue.withValues(alpha: 0.2),
                                AppColors.primaryBlue.withValues(alpha: 0.1),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            border: Border.all(
                              color: AppColors.primaryBlue.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.location_on_rounded,
                            size: 40,
                            color: AppColors.primaryBlue,
                          ),
                        )
                        .animate()
                        .scale(duration: 600.ms, curve: Curves.elasticOut),

                    const SizedBox(height: 24),

                    // Title
                    const Text(
                          'Enable Location Access',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: -0.5,
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 600.ms),

                    const SizedBox(height: 12),

                    // Description
                    Text(
                          'Ride Deliva uses your location to search you with nearby drivers and provide accurate live tracking.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withValues(alpha: 0.6),
                            height: 1.5,
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 600.ms),

                    const SizedBox(height: 32),

                    // Permissions list
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: _permissions
                            .asMap()
                            .entries
                            .map((entry) {
                              final index = entry.key;
                              final permission = entry.value;
                              final isEnabled = _isPermissionEnabled(permission.type);
                              
                              return Column(
                                children: [
                                  _buildPermissionItem(
                                    permission,
                                    isEnabled,
                                  ),
                                  if (index < _permissions.length - 1)
                                    Divider(
                                      color: Colors.white.withValues(alpha: 0.1),
                                      height: 1,
                                      indent: 64,
                                    ),
                                ],
                              );
                            })
                            .toList(),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 600.ms),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Allow & Continue button (fixed at bottom)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0A0E27),
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withValues(alpha: 0.05),
                    width: 1,
                  ),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _navigateToHome,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text(
                          'Allow & Continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionItem(PermissionInfo permission, bool isEnabled) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              permission.icon,
              color: AppColors.primaryBlue,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  permission.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  permission.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
          // Toggle switch
          Switch(
            value: isEnabled,
            onChanged: (value) {
              if (value) {
                _requestPermission(permission.type);
              }
            },
            activeColor: AppColors.primaryBlue,
            activeTrackColor: AppColors.primaryBlue.withValues(alpha: 0.3),
            inactiveThumbColor: Colors.white.withValues(alpha: 0.3),
            inactiveTrackColor: Colors.white.withValues(alpha: 0.1),
          ),
        ],
      ),
    );
  }
}

class PermissionInfo {
  final PermissionType type;
  final IconData icon;
  final String title;
  final String description;
  final Permission permission;

  const PermissionInfo({
    required this.type,
    required this.icon,
    required this.title,
    required this.description,
    required this.permission,
  });
}
