import 'package:flutter/material.dart';

import '../activity/activity_screen.dart';
import '../profile/profile_screen.dart';
import '../trips/trips_screen.dart';
import '../wallet/wallet_screen.dart';
import 'widgets/driver_bottom_navigation.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const _navy = Color(0xFF071A35);
  static const _card = Color(0xFF193156);
  static const _blue = Color(0xFF2F80ED);
  static const _green = Color(0xFF10B981);

  int _currentIndex = 0;
  bool _isOnline = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _navy,
      body: SafeArea(
        child: _currentIndex == 1
            ? const TripsScreen()
            : _currentIndex == 2
                ? const WalletScreen()
                : _currentIndex == 3
                    ? const ActivityScreen()
                    : _currentIndex == 4
                        ? const ProfileScreen()
                        : _buildDashboard(),
      ),
      bottomNavigationBar: DriverBottomNavigation(
        currentIndex: _currentIndex,
        onTap: _selectTab,
      ),
    );
  }

  Widget _buildDashboard() {
    return Column(
      children: [
        _header(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _profileCard(),
                const SizedBox(height: 16),
                _earningsCard(),
                const SizedBox(height: 16),
                _quickActions(),
                const SizedBox(height: 16),
                _availabilityCard(),
                const SizedBox(height: 16),
                _bonusCard(),
                const SizedBox(height: 16),
                _recentTrips(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          _headerButton(Icons.arrow_back_rounded, 'Back'),
          const Expanded(
            child: Center(
              child: Text(
                'Dashboard',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          _headerButton(Icons.notifications_none_rounded, 'Notifications'),
        ],
      ),
    );
  }

  Widget _headerButton(IconData icon, String label) {
    return SizedBox(
      width: 40,
      height: 40,
      child: IconButton(
        tooltip: label,
        onPressed: () {},
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.white.withValues(alpha: 0.05),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        icon: Icon(icon, size: 20),
      ),
    );
  }

  Widget _profileCard() {
    return _panel(
      color: _card,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF2F80ED).withValues(alpha: 0.4),
                    width: 2,
                  ),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: _isOnline ? _green : const Color(0xFF778399),
                    shape: BoxShape.circle,
                    border: Border.all(color: _navy, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      const Text(
                        'Good Afternoon, David',
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.4,
                          letterSpacing: -0.4,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      _statusBadge(_isOnline ? 'Online' : 'Offline'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Stay active, keep your acceptance high, and maximize today's earnings.",
                    style: TextStyle(
                      color: Color(0xA6FFFFFF),
                      fontSize: 13,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _earningsCard() {
    const stats = [
      ('Trips Completed', '12'),
      ('Online Time', '6h 24m'),
      ('Acceptance Rate', '96%'),
      ('Rating', '4.9★'),
    ];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _blue.withValues(alpha: 0.25),
            const Color(0xFF1B3F7A).withValues(alpha: 0.35),
            Colors.white.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _blue.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 40,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "TODAY'S EARNINGS",
                      style: TextStyle(
                        color: Color(0x8CFFFFFF),
                        fontSize: 12,
                        letterSpacing: 3.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '₦28,450',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        height: 1.25,
                        letterSpacing: -0.6,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text(
                  'Live',
                  style: TextStyle(color: Color(0xCCFFFFFF), fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.7,
            ),
            itemBuilder: (context, index) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    stats[index].$1.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0x80FFFFFF),
                      fontSize: 10,
                      letterSpacing: 1.3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    stats[index].$2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      height: 1.3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickActions() {
    const actions = [
      (Icons.bar_chart_rounded, 'View Earnings', true),
      (Icons.south_rounded, 'Withdraw', false),
      (Icons.auto_awesome_rounded, 'Bonuses', false),
      (Icons.headset_mic_outlined, 'Support', false),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 56,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        final highlighted = action.$3;
        return Material(
          color: highlighted ? _blue : Colors.white,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: highlighted
                    ? [
                        BoxShadow(
                          color: _blue.withValues(alpha: 0.25),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ]
                    : null,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    action.$1,
                    size: 18,
                    color: highlighted ? Colors.white : _card,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      action.$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: highlighted ? Colors.white : _card,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _availabilityCard() {
    return _panel(
      color: _card,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Eyebrow('AVAILABILITY'),
                SizedBox(height: 4),
                Text(
                  'Online / Offline',
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            selected: {_isOnline},
            onSelectionChanged: (selection) => setState(
              () => _isOnline = selection.first,
            ),
            segments: const [
              ButtonSegment(value: true, label: Text('On')),
              ButtonSegment(value: false, label: Text('Off')),
            ],
            style: ButtonStyle(
              visualDensity: VisualDensity.compact,
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 9, vertical: 8),
              ),
              textStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 11)),
              backgroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? _blue
                    : _card,
              ),
              foregroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? Colors.white
                    : const Color(0xB3FFFFFF),
              ),
              side: WidgetStatePropertyAll(
                BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bonusCard() {
    return _panel(
      color: _card,
      padding: const EdgeInsets.all(16),
      borderColor: _blue.withValues(alpha: 0.2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Eyebrow('ACTIVE BONUS'),
                    SizedBox(height: 6),
                    Text(
                      'Complete 5 more trips',
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Earn ₦5,000 Bonus',
                      style: TextStyle(
                        color: Color(0xB3FFFFFF),
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _blue.withValues(alpha: 0.2),
                  border: Border.all(color: _blue.withValues(alpha: 0.2)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'In progress',
                  style: TextStyle(color: Color(0xFF8FC0FF), fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.55,
              minHeight: 8,
              backgroundColor: Color(0x1AFFFFFF),
              valueColor: AlwaysStoppedAnimation(_blue),
            ),
          ),
        ],
      ),
    );
  }

  Widget _recentTrips() {
    const trips = [
      ('Airport ride to Lekki', 'Ride • Today, 8:42 AM', '₦8,400', 'Completed'),
      (
        'Delivery payout from Victoria Island',
        'Delivery • Yesterday, 6:15 PM',
        '+ ₦3,250',
        'Paid',
      ),
      (
        'Wallet top up via bank transfer',
        'Wallet • Yesterday, 11:03 AM',
        '+ ₦20,000',
        'Successful',
      ),
    ];
    return _panel(
      color: _card,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent Trips',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _selectTab(1),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xB3FFFFFF),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: const Size(0, 32),
                ),
                child: const Text('See all', style: TextStyle(fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (var index = 0; index < trips.length; index++) ...[
            if (index > 0) const SizedBox(height: 10),
            _tripRow(trips[index]),
          ],
        ],
      ),
    );
  }

  Widget _tripRow((String, String, String, String) trip) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xB30F2A57),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.$1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  trip.$2,
                  style: const TextStyle(
                    color: Color(0x99FFFFFF),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                trip.$3,
                style: TextStyle(
                  color: trip.$3.startsWith('+')
                      ? const Color(0xFF6EE7B7)
                      : Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              _statusBadge(trip.$4),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: _green.withValues(alpha: 0.15),
        border: Border.all(color: const Color(0x3334D399)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: const Color(0xFF6EE7B7),
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _panel({
    required Color color,
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
    Color? borderColor,
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor ?? Colors.white.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }

  void _selectTab(int index) {
    if (index < 0 || index > 4) return;
    setState(() => _currentIndex = index);
  }
}

class _Eyebrow extends StatelessWidget {
  final String text;

  const _Eyebrow(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0x80FFFFFF),
        fontSize: 11,
        letterSpacing: 1.4,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
