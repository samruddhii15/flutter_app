import 'package:flutter/material.dart';

class WorkerManagementScreen extends StatefulWidget {
  const WorkerManagementScreen({super.key});

  @override
  State<WorkerManagementScreen> createState() => _WorkerManagementScreenState();
}

class _WorkerManagementScreenState extends State<WorkerManagementScreen> {
  List<Map<String, dynamic>> activeWorkers = [
    {
      'name': 'Ravi Kumar',
      'branch': 'North Farm',
      'assignedWork': 'Irrigation & soil maintenance',
      'workingDays': 26,
      'holidays': 4,
      'recentActivity': [
        'Checked irrigation lines at 09:00',
        'Updated fertilizer inventory at 11:30',
      ],
    },
    {
      'name': 'Suresh Patil',
      'branch': 'East Branch',
      'assignedWork': 'Pesticide monitoring',
      'workingDays': 25,
      'holidays': 5,
      'recentActivity': [
        'Applied pesticide on plot B at 08:30',
      ],
    },
  ];

  List<Map<String, dynamic>> inactiveWorkers = [
    {
      'name': 'Amit Sharma',
      'branch': 'South Branch',
      'assignedWork': 'Fertilizer distribution',
      'workingDays': 20,
      'holidays': 10,
      'recentActivity': ['On leave - family reasons'],
    },
  ];

  final TextEditingController nameController = TextEditingController();
  final TextEditingController branchController = TextEditingController();

  // Add worker bottom sheet
  void _showAddWorkerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Add New Worker",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Worker Username",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: branchController,
                decoration: InputDecoration(
                  labelText: "Assign Branch",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  final name = nameController.text.trim();
                  final branch = branchController.text.trim();

                  if (name.isEmpty || branch.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please fill all fields')),
                    );
                    return;
                  }

                  setState(() {
                    activeWorkers.add({
                      'name': name,
                      'branch': branch,
                      'assignedWork': 'Not assigned yet',
                      'workingDays': 0,
                      'holidays': 0,
                      'recentActivity': ['New worker added'],
                    });
                  });

                  nameController.clear();
                  branchController.clear();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Worker'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Show worker detail dialog
  void _showWorkerDetails(Map<String, dynamic> worker, bool isActive) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: isActive ? Colors.green : Colors.grey,
                    child: Icon(
                        isActive ? Icons.person : Icons.person_off,
                        color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(worker['name'] ?? '',
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(worker['branch'] ?? '',
                              style: TextStyle(
                                  color: Colors.grey.shade700, fontSize: 13)),
                        ]),
                  ),
                ]),
                const SizedBox(height: 20),
                _infoRow("Assigned Work", worker['assignedWork'] ?? '—'),
                _infoRow("Working Days", "${worker['workingDays']} days"),
                _infoRow("Holidays", "${worker['holidays']} days"),
                const SizedBox(height: 10),
                const Text("Recent Activity:",
                    style:
                    TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 6),
                ...(worker['recentActivity'] as List<String>)
                    .map((a) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.circle,
                          size: 8, color: Colors.grey),
                      const SizedBox(width: 6),
                      Expanded(child: Text(a)),
                    ],
                  ),
                )),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("Close"),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 130,
            child: Text("$title:",
                style:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          ),
          Expanded(
              child: Text(value,
                  style: const TextStyle(fontSize: 14, color: Colors.black87))),
        ],
      ),
    );
  }

  Widget _buildWorkerCard(Map<String, dynamic> worker, {bool active = true}) {
    return InkWell(
      onTap: () => _showWorkerDetails(worker, active),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: active ? Colors.green.shade50 : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 6,
                offset: const Offset(2, 2))
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: active ? Colors.green : Colors.grey,
              child: Icon(active ? Icons.person : Icons.person_off,
                  color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(worker['name'] ?? '—',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(worker['branch'] ?? '',
                        style: TextStyle(
                            color: Colors.grey.shade700, fontSize: 13)),
                  ]),
            ),
            Icon(active ? Icons.check_circle : Icons.do_not_disturb_on,
                color: active ? Colors.green : Colors.redAccent),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text('Worker Management',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: ListView(
          children: [
            const Text('Active Workers',
                style: TextStyle(
                    color: Colors.green,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...activeWorkers
                .map((worker) => _buildWorkerCard(worker, active: true))
                .toList(),
            const SizedBox(height: 20),
            const Text('Inactive / On Leave',
                style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...inactiveWorkers
                .map((worker) => _buildWorkerCard(worker, active: false))
                .toList(),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddWorkerSheet,
        label: const Text("Add Worker"),
        icon: const Icon(Icons.person_add),
        backgroundColor: Colors.green,
      ),
    );
  }
}
