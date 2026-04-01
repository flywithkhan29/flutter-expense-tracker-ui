import 'package:flutter/material.dart';
import 'add_transaction_screen.dart'; // ✅ Import the new screen

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

// ─────────────────────────────────────────
// MAIN DASHBOARD SCREEN
// ─────────────────────────────────────────
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),

      // ── TOP APP BAR ──
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          'My Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),

      // ── BODY ──
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── BALANCE CARD ──
            _buildBalanceCard(),

            const SizedBox(height: 24),

            // ── STATS ROW ──
            _buildStatsRow(),

            const SizedBox(height: 24),

            // ── SECTION TITLE ──
            const Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3142),
              ),
            ),

            const SizedBox(height: 12),

            // ── TRANSACTION LIST ──
            _buildTransactionItem(
              icon: Icons.arrow_downward_rounded,
              iconColor: Colors.white,
              iconBg: Colors.green,
              title: 'Salary Received',
              subtitle: 'Oct 1, 2025 · Income',
              amount: '+ \$3,500.00',
              amountColor: Colors.green,
            ),

            const SizedBox(height: 10),

            _buildTransactionItem(
              icon: Icons.arrow_upward_rounded,
              iconColor: Colors.white,
              iconBg: Colors.redAccent,
              title: 'Rent Payment',
              subtitle: 'Oct 3, 2025 · Expense',
              amount: '- \$1,200.00',
              amountColor: Colors.redAccent,
            ),

            const SizedBox(height: 10),

            _buildTransactionItem(
              icon: Icons.arrow_downward_rounded,
              iconColor: Colors.white,
              iconBg: Colors.green,
              title: 'Freelance Project',
              subtitle: 'Oct 5, 2025 · Income',
              amount: '+ \$800.00',
              amountColor: Colors.green,
            ),

            const SizedBox(height: 10),

            _buildTransactionItem(
              icon: Icons.arrow_upward_rounded,
              iconColor: Colors.white,
              iconBg: Colors.redAccent,
              title: 'Grocery Shopping',
              subtitle: 'Oct 6, 2025 · Expense',
              amount: '- \$150.00',
              amountColor: Colors.redAccent,
            ),

            const SizedBox(height: 10),

            _buildTransactionItem(
              icon: Icons.arrow_upward_rounded,
              iconColor: Colors.white,
              iconBg: Colors.redAccent,
              title: 'Netflix Subscription',
              subtitle: 'Oct 7, 2025 · Expense',
              amount: '- \$550.00',
              amountColor: Colors.redAccent,
            ),

            // ── BOTTOM PADDING so FAB doesn't cover last item ──
            const SizedBox(height: 80),

          ],
        ),
      ),

      // ── FLOATING ACTION BUTTON ──
      // Tapping this navigates to AddTransactionScreen
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        shape: const CircleBorder(),
        onPressed: () {
          // ✅ Navigator.push — pushes AddTransactionScreen on top of Dashboard
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTransactionScreen(),
            ),
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 30,
        ),
      ),

      // ── BOTTOM NAV BAR ──
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz_rounded),
            label: 'Transactions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart_rounded),
            label: 'Analytics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // BALANCE CARD WIDGET
  // ─────────────────────────────────────────
  Widget _buildBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.teal, Color(0xFF00796B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Balance',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 8),
          const Text(
            '\$2,400.00',
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.trending_up, color: Colors.greenAccent, size: 18),
              const SizedBox(width: 6),
              const Text(
                '+12.5% this month',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Oct 2025',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // INCOME / EXPENSE STATS ROW
  // ─────────────────────────────────────────
  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            label: 'Total Income',
            amount: '\$4,300.00',
            icon: Icons.arrow_downward_rounded,
            color: Colors.green,
            bgColor: const Color(0xFFE8F5E9),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            label: 'Total Expense',
            amount: '\$1,900.00',
            icon: Icons.arrow_upward_rounded,
            color: Colors.redAccent,
            bgColor: const Color(0xFFFFEBEE),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String label,
    required String amount,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: bgColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(fontSize: 11, color: Colors.grey[700]),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    amount,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  // SINGLE TRANSACTION ITEM
  // ─────────────────────────────────────────
  Widget _buildTransactionItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String subtitle,
    required String amount,
    required Color amountColor,
  }) {
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      color: Colors.white,
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: iconBg,
          child: Icon(icon, color: iconColor, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Color(0xFF2D3142),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey[500]),
        ),
        trailing: Text(
          amount,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: amountColor,
          ),
        ),
      ),
    );
  }
}