import 'package:flutter/material.dart';

// Import local admin section screens (same folder)
import 'branch_management_screen.dart';
import 'worker_management_screen.dart';
import 'stock_management_screen.dart';
import 'ai_recommendations_screen.dart';
import 'low_stock_alerts_screen.dart';
import 'customer_data_screen.dart';
import 'reports_analytics_screen.dart';

/// AdminScreen acts as the login screen (so RoleSelection -> AdminScreen works)
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;

  // simple validation
  void _login() {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Please enter both fields"),
        backgroundColor: Colors.redAccent,
      ));
      return;
    }

    if (username == 'admin' && password == 'admin123') {
      // push to dashboard (replace current)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AdminDashboardScreen(username: username),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Invalid credentials"),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4CAF50), // GREEN THEME BACKGROUND
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.admin_panel_settings,
                    size: 70,
                    color: Colors.green,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Admin Login",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Username
                  TextField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person),
                      hintText: "Username",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Password
                  TextField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock),
                      hintText: "Password",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () => setState(() =>
                        isPasswordVisible = !isPasswordVisible),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: _login,
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Admin dashboard with drawer switching between 7 sections.
/// Each section is loaded from the local section screens above.
class AdminDashboardScreen extends StatefulWidget {
  final String username;
  const AdminDashboardScreen({super.key, required this.username});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int selectedIndex = 0;

  final List<String> sections = [
    "Branch Management",
    "Worker Management",
    "Stock & Plant Management",
    "AI Recommendations",
    "Low Stock Alerts",
    "Customer Data",
    "Reports & Analytics",
  ];

  final List<IconData> icons = [
    Icons.account_tree,
    Icons.people,
    Icons.grass,
    Icons.smart_toy,
    Icons.warning,
    Icons.person_search,
    Icons.analytics,
  ];

  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return const BranchManagementScreen();
      case 1:
        return const WorkerManagementScreen();
      case 2:
        return const StockManagementScreen();
      case 3:
        return const AIRecommendationsScreen();
      case 4:
        return const LowStockAlertsScreen();
      case 5:
        return const CustomerDataScreen();
      case 6:
        return const ReportsAnalyticsScreen();
      default:
        return const SizedBox();
    }
  }

  Drawer _buildDrawer() {
    return Drawer(
      width: 280,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const ListTile(
              leading: Icon(Icons.spa, color: Colors.green, size: 28),
              title: Text(
                "Croplink360",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.green,
              child: Text(
                "A",
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.username,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const Text("Admin", style: TextStyle(color: Colors.grey)),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: sections.length,
                itemBuilder: (context, index) {
                  bool selected = index == selectedIndex;
                  return ListTile(
                    leading: Icon(
                      icons[index],
                      color: selected ? Colors.green : Colors.black87,
                    ),
                    title: Text(
                      sections[index],
                      style: TextStyle(
                        fontWeight:
                        selected ? FontWeight.bold : FontWeight.normal,
                        color: selected ? Colors.green : Colors.black87,
                      ),
                    ),
                    tileColor:
                    selected ? Colors.green.withOpacity(0.1) : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () {
                      setState(() => selectedIndex = index);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminScreen()),
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label:
                const Text("Logout", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        title: Text(sections[selectedIndex]),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: _getPage(selectedIndex),
      ),
    );
  }
}
