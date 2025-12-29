import 'package:flutter/material.dart';

class HomePage1 extends StatelessWidget {
  const HomePage1({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F8),
      body: SafeArea(
        child: Stack(
          children: [_buildHeader(size), _buildBody(size), _buildSideMenu()],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _buildHeader(Size size) {
    return Container(
      height: size.height * 0.28,
      decoration: const BoxDecoration(
        color: Color(0xFF1E2A4A),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            // Top bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("13:45", style: TextStyle(color: Colors.white)),
                Icon(Icons.battery_full, color: Colors.white),
              ],
            ),
            const SizedBox(height: 16),

            // Profile Row
            Row(
              children: [
                const CircleAvatar(
                  radius: 26,
                  backgroundImage: AssetImage("assets/profile.jpg"),
                ),
                const SizedBox(width: 12),
                const Text(
                  "User Name",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                _iconCircle(Icons.cloud),
                const SizedBox(width: 8),
                _iconCircle(Icons.notifications),
              ],
            ),

            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _actionButton(
                  title: "Make Order",
                  icon: Icons.inventory_2,
                  color: Colors.green,
                ),
                _actionButton(
                  title: "Order History",
                  icon: Icons.history,
                  color: Colors.orange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ================= BODY =================
  Widget _buildBody(Size size) {
    return Positioned(
      top: size.height * 0.25,
      left: 0,
      right: 0,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 80, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("New Notifications"),
            _notificationCard(),
            _notificationCard(),
            _notificationCard(),

            const SizedBox(height: 20),

            _sectionTitle("New Products"),
            Row(
              children: [
                _productCard(),
                const SizedBox(width: 12),
                _productCard(),
              ],
            ),

            const SizedBox(height: 20),

            _orderStatusCard(),
          ],
        ),
      ),
    );
  }

  // ================= SIDE MENU =================
  Widget _buildSideMenu() {
    return Positioned(
      right: 0,
      top: 120,
      child: Container(
        width: 60,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: const BoxDecoration(
          color: Color(0xFF1E2A4A),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            bottomLeft: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            _SideIcon(Icons.grid_view),
            _SideIcon(Icons.shopping_cart),
            _SideIcon(Icons.list_alt),
            _SideIcon(Icons.home, active: true),
          ],
        ),
      ),
    );
  }

  // ================= COMPONENTS =================
  Widget _iconCircle(IconData icon) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: Colors.white.withOpacity(0.15),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }

  Widget _actionButton({
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 6),
          Text(title),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _notificationCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Notification type or Subject",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4),
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _productCard() {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Container(height: 80, color: Colors.grey.shade200),
            const SizedBox(height: 8),
            const Text("Product Name"),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.location_on, size: 14),
                SizedBox(width: 4),
                Text("120"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _orderStatusCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Order ID: 123654"),
              Text("Date: 00/00/00"),
              Text("Total Price: 00,000"),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Pending", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ================= SIDE ICON =================
class _SideIcon extends StatelessWidget {
  final IconData icon;
  final bool active;

  const _SideIcon(this.icon, {this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: active ? Colors.orange : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}
