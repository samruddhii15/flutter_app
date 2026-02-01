import 'package:flutter/material.dart';

class BranchBookingScreen extends StatefulWidget {
  @override
  State<BranchBookingScreen> createState() => _BranchBookingScreenState();
}

class _BranchBookingScreenState extends State<BranchBookingScreen> {
  List<Map<String, dynamic>> bookings = [
    {
      "customer": "Neha Kulkarni",
      "orderId": "BK-1001",
      "date": "2025-11-14",
      "plant": "Monstera Deliciosa",
      "quantity": 4,
      "status": "Pending"
    },
    {
      "customer": "Rajesh Patel",
      "orderId": "BK-1002",
      "date": "2025-11-15",
      "plant": "Peace Lily",
      "quantity": 6,
      "status": "Confirmed"
    },
    {
      "customer": "Aditi Shah",
      "orderId": "BK-1003",
      "date": "2025-11-17",
      "plant": "Snake Plant",
      "quantity": 10,
      "status": "Ready"
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.orange.shade400;
      case "Confirmed":
        return Colors.blue.shade400;
      case "Ready":
        return Colors.green.shade500;
      case "Cancelled":
        return Colors.red.shade400;
      default:
        return Colors.grey;
    }
  }

  void _updateStatus(int index, String newStatus) {
    setState(() {
      bookings[index]["status"] = newStatus;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.lightGreen.shade600,
        elevation: 0,
        title: const Text(
          "Bookings & Orders",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.separated(
          itemCount: bookings.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            var booking = bookings[index];
            return Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.lightGreen.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        booking["customer"],
                        style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 18,
                            fontWeight: FontWeight.w700),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.lightGreen.shade700,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          booking["date"],
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    booking["orderId"],
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${booking["quantity"]} × ${booking["plant"]}",
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: _statusColor(booking["status"]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      booking["status"],
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _actionBtn("Confirm", Colors.green, () {
                        _updateStatus(index, "Confirmed");
                      }),
                      _actionBtn("Ready", Colors.blueGrey, () {
                        _updateStatus(index, "Ready");
                      }),
                      _actionBtn("Cancel", Colors.red.shade600, () {
                        _updateStatus(index, "Cancelled");
                      }),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _actionBtn(String text, Color color, VoidCallback onTap) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            text,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
