import 'package:flutter/material.dart';

// Feature Screens
import 'branch_info_screen.dart';
import 'branch_stock_screen.dart';
import 'branch_qr_screen.dart';
import 'branch_booking_screen.dart';

class WorkerScreen extends StatefulWidget {
  const WorkerScreen({super.key});

  @override
  State<WorkerScreen> createState() => _WorkerScreenState();
}

class _WorkerScreenState extends State<WorkerScreen> {
  final TextEditingController accessController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();

  bool accessGranted = false;
  final String correctCode = "12345";

  List<String> registeredWorkers = [
    "rahul123",
    "sneha88",
    "arjun45",
  ];

  // Step 1: Validate Access Code
  void checkAccess() {
    if (accessController.text.trim() == correctCode) {
      setState(() => accessGranted = true);
    } else {
      _showDialog("Invalid Access Code");
    }
  }

  // Step 2: Validate Username
  void checkUsername() {
    String username = usernameController.text.trim().toLowerCase();

    if (username.isEmpty) {
      _toast("Enter username");
      return;
    }

    if (registeredWorkers.contains(username)) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => WorkerBranchSelection(username: username),
        ),
      );
    } else {
      _newWorkerDialog(username);
    }
  }

  void _newWorkerDialog(String username) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Worker?"),
        content: Text("Username '$username' not found. Register now?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("No")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WorkerRegisterScreen(
                    prefillUsername: username,
                    onRegister: (newUser) {
                      setState(() {
                        registeredWorkers.add(newUser);
                      });
                      usernameController.text = newUser;
                      Navigator.pop(context);
                      _toast("Registered Successfully!");
                    },
                  ),
                ),
              );
            },
            child: const Text("Register"),
          ),
        ],
      ),
    );
  }

  void _showDialog(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(msg),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
        ],
      ),
    );
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  // Main UI
  @override
  Widget build(BuildContext context) {
    return accessGranted ? _usernameUI() : _accessCodeUI();
  }

  // Step 1 UI - Access Screen
  Widget _accessCodeUI() {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: SingleChildScrollView(
          child: _boxContainer(
            Column(
              children: [
                Icon(Icons.engineering, size: 60, color: Colors.green.shade800),
                const SizedBox(height: 15),
                const Text("Worker Access", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                TextField(
                  controller: accessController,
                  keyboardType: TextInputType.number,
                  decoration: _inputDecor("Enter Access Code", Icons.lock_outline),
                ),
                const SizedBox(height: 25),
                _button("Continue", checkAccess),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Step 2 UI - Username Screen
  Widget _usernameUI() {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: _boxContainer(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Worker Login", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                controller: usernameController,
                decoration: _inputDecor("Enter username", Icons.person),
              ),
              const SizedBox(height: 20),
              _button("Login", checkUsername),
              const SizedBox(height: 10),
              const Text(
                "New user? It will ask to register automatically.",
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // UI Helpers
  Widget _boxContainer(Widget child) {
    return Container(
      padding: const EdgeInsets.all(25),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: child,
    );
  }

  InputDecoration _inputDecor(String text, IconData icon) {
    return InputDecoration(
      hintText: text,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _button(String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green.shade800,
          padding: const EdgeInsets.all(14),
        ),
        child: Text(text, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////
// REGISTER WORKER SCREEN
//////////////////////////////////////////////////////////////////

class WorkerRegisterScreen extends StatefulWidget {
  final String prefillUsername;
  final Function(String) onRegister;

  const WorkerRegisterScreen({
    super.key,
    required this.prefillUsername,
    required this.onRegister,
  });

  @override
  State<WorkerRegisterScreen> createState() => _WorkerRegisterScreenState();
}

class _WorkerRegisterScreenState extends State<WorkerRegisterScreen> {
  final username = TextEditingController();
  final mobile = TextEditingController();
  final email = TextEditingController();
  final branch = TextEditingController();

  @override
  void initState() {
    username.text = widget.prefillUsername;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        title: const Text("Register Worker"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: _regBox(),
      ),
    );
  }

  Widget _regBox() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          const Text("Registration Form", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _field(username, "Username"),
          _field(mobile, "Mobile Number"),
          _field(email, "Email"),
          _field(branch, "Choose Branch"),
          const SizedBox(height: 20),
          _button("Register", () {
            widget.onRegister(username.text.trim());
          }),
        ],
      ),
    );
  }

  Widget _field(TextEditingController c, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextField(
      controller: c,
      decoration: _dec(text),
    ),
  );

  InputDecoration _dec(String text) => InputDecoration(
    labelText: text,
    filled: true,
    fillColor: Colors.grey.shade100,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
  );

  Widget _button(String text, VoidCallback onTap) => SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade800, padding: const EdgeInsets.all(14)),
      child: Text(text),
    ),
  );
}

//////////////////////////////////////////////////////////////////
// BRANCH SELECTION SCREEN
//////////////////////////////////////////////////////////////////

class WorkerBranchSelection extends StatelessWidget {
  final String username;
  const WorkerBranchSelection({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    List<String> branches = ["A", "B", "C"];
    return Scaffold(
      appBar: AppBar(
        title: Text("Hello, $username"),
        backgroundColor: Colors.green,
      ),
      backgroundColor: Colors.white, // White background

      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        children: List.generate(
          branches.length,
              (i) => GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => WorkerBranchPage(branch: branches[i]),
              ),
            ),
            child: Card(
              color: Colors.lightGreen.shade300, // Light green card
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              elevation: 4,
              child: Center(
                child: Text(
                  "Branch ${branches[i]}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////
// FEATURES SCREEN
//////////////////////////////////////////////////////////////////

class WorkerBranchPage extends StatelessWidget {
  final String branch;
  const WorkerBranchPage({super.key, required this.branch});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> features = [
      {"title": "Branch Info", "screen": BranchInfoScreen()},
      {"title": "Stock Management", "screen": BranchStockScreen()},
      {"title": "QR Scan / Generate", "screen": BranchQRScreen()},
      {"title": "Bookings & Orders", "screen": BranchBookingScreen()},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Branch $branch"),
        backgroundColor: Colors.green,
      ),

      backgroundColor: Colors.white, // Light background

      body: ListView(
        padding: const EdgeInsets.all(14),
        children: features
            .map((e) => Card(
          color: Colors.green.shade200, // Light green background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 3,
          child: ListTile(
            title: Text(
              e["title"],
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => e["screen"]),
            ),
          ),
        ))
            .toList(),
      ),
    );
  }
}