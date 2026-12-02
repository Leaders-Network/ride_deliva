import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Orders',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Track your orders and history',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Tabs
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withOpacity(0.5),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                tabs: const [
                  Tab(text: 'Active'),
                  Tab(text: 'Completed'),
                  Tab(text: 'Cancelled'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildActiveOrders(),
                  _buildCompletedOrders(),
                  _buildCancelledOrders(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveOrders() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildOrderCard(
          orderId: '#ORD-2024-1234',
          type: 'Ride',
          icon: Icons.directions_car,
          iconColor: AppColors.primaryBlue,
          status: 'In Progress',
          statusColor: Colors.green,
          from: 'Ikeja',
          to: 'Lekki Phase 1',
          amount: '₦2,500',
          time: '15 mins ago',
        ),
        const SizedBox(height: 12),
        _buildOrderCard(
          orderId: '#ORD-2024-1233',
          type: 'Food',
          icon: Icons.restaurant,
          iconColor: Colors.orange,
          status: 'Preparing',
          statusColor: Colors.amber,
          from: 'Pizza Palace',
          to: 'Deliver to: Victoria Island',
          amount: '₦3,200',
          time: '8 mins ago',
        ),
      ],
    );
  }

  Widget _buildCompletedOrders() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildOrderCard(
          orderId: '#ORD-2024-1232',
          type: 'Ride',
          icon: Icons.directions_car,
          iconColor: AppColors.primaryBlue,
          status: 'Completed',
          statusColor: Colors.green,
          from: 'Surulere',
          to: 'Yaba',
          amount: '₦1,800',
          time: 'Today, 11:30 AM',
          isCompleted: true,
        ),
        const SizedBox(height: 12),
        _buildOrderCard(
          orderId: '#ORD-2024-1231',
          type: 'Package',
          icon: Icons.inventory_2_outlined,
          iconColor: Colors.amber,
          status: 'Completed',
          statusColor: Colors.green,
          from: 'Pick up: Ajah',
          to: 'Drop off: Lekki',
          amount: '₦1,500',
          time: 'Yesterday, 6:45 PM',
          isCompleted: true,
        ),
        const SizedBox(height: 12),
        _buildOrderCard(
          orderId: '#ORD-2024-1230',
          type: 'Food',
          icon: Icons.restaurant,
          iconColor: Colors.orange,
          status: 'Completed',
          statusColor: Colors.green,
          from: 'Fresh Market',
          to: 'Delivered',
          amount: '₦4,200',
          time: 'Yesterday, 2:15 PM',
          isCompleted: true,
        ),
        const SizedBox(height: 12),
        _buildOrderCard(
          orderId: '#ORD-2024-1229',
          type: 'Ride',
          icon: Icons.directions_car,
          iconColor: AppColors.primaryBlue,
          status: 'Completed',
          statusColor: Colors.green,
          from: 'Ikeja',
          to: 'Airport',
          amount: '₦5,500',
          time: '27 Nov, 8:20 AM',
          isCompleted: true,
        ),
        const SizedBox(height: 12),
        _buildOrderCard(
          orderId: '#ORD-2024-1228',
          type: 'Package',
          icon: Icons.inventory_2_outlined,
          iconColor: Colors.amber,
          status: 'Completed',
          statusColor: Colors.green,
          from: 'Pick up: Marina',
          to: 'Drop off: Festac',
          amount: '₦2,800',
          time: '26 Nov, 4:30 PM',
          isCompleted: true,
        ),
      ],
    );
  }

  Widget _buildCancelledOrders() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildOrderCard(
          orderId: '#ORD-2024-1227',
          type: 'Ride',
          icon: Icons.directions_car,
          iconColor: AppColors.primaryBlue,
          status: 'Cancelled',
          statusColor: Colors.red,
          from: 'Ikoyi',
          to: 'Lekki',
          amount: '₦3,000',
          time: '25 Nov, 10:15 AM',
          isCancelled: true,
        ),
        const SizedBox(height: 12),
        _buildOrderCard(
          orderId: '#ORD-2024-1226',
          type: 'Food',
          icon: Icons.restaurant,
          iconColor: Colors.orange,
          status: 'Cancelled',
          statusColor: Colors.red,
          from: 'Restaurant Hub',
          to: 'Not delivered',
          amount: '₦2,500',
          time: '24 Nov, 7:30 PM',
          isCancelled: true,
        ),
      ],
    );
  }

  Widget _buildOrderCard({
    required String orderId,
    required String type,
    required IconData icon,
    required Color iconColor,
    required String status,
    required Color statusColor,
    required String from,
    required String to,
    required String amount,
    required String time,
    bool isCompleted = false,
    bool isCancelled = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          type,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      orderId,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.backgroundDark,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: iconColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        from,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 1,
                        height: 20,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        to,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.access_time,
                color: Colors.white.withOpacity(0.5),
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                time,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 13,
                ),
              ),
              const Spacer(),
              Text(
                amount,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (isCompleted) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primaryBlue,
                      side: const BorderSide(color: AppColors.primaryBlue),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Reorder'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Rate'),
                  ),
                ),
              ],
            ),
          ],
          if (!isCompleted && !isCancelled) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Track Order'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
