import 'package:flutter/material.dart';

class StockManagementScreen extends StatefulWidget {
  const StockManagementScreen({super.key});

  @override
  State<StockManagementScreen> createState() => _StockManagementScreenState();
}

class _StockManagementScreenState extends State<StockManagementScreen> {
  final Map<String, List<Map<String, dynamic>>> branchStockData = {
    'Branch A': [
      {'name': 'Bio Fertilizer', 'quantity': 18, 'status': 'Available'},
      {'name': 'Fresh Carrots', 'quantity': 5, 'status': 'Low Stock'},
      {'name': 'Garden Tools Set', 'quantity': 0, 'status': 'Out of Stock'},
    ],
    'Branch B': [
      {'name': 'Organic Apples', 'quantity': 12, 'status': 'Available'},
      {'name': 'Tomato Seeds', 'quantity': 3, 'status': 'Low Stock'},
      {'name': 'Plant Pots', 'quantity': 8, 'status': 'Available'},
    ],
    'Branch C': [
      {'name': 'Soil Compost', 'quantity': 0, 'status': 'Out of Stock'},
      {'name': 'Neem Pesticide', 'quantity': 6, 'status': 'Available'},
      {'name': 'Lawn Grass Seeds', 'quantity': 2, 'status': 'Low Stock'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Branch-wise Stock Management",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 3,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: branchStockData.keys.length,
        itemBuilder: (context, index) {
          final branchName = branchStockData.keys.elementAt(index);
          return _buildBranchCard(branchName, branchStockData[branchName]!);
        },
      ),
    );
  }

  Widget _buildBranchCard(String branchName, List<Map<String, dynamic>> stocks) {
    return GestureDetector(
      onTap: () => _showStockDetails(branchName, stocks),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: const Offset(2, 4),
            )
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.store_mall_directory_rounded,
                color: Colors.green, size: 35),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                branchName,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey)
          ],
        ),
      ),
    );
  }

  void _showStockDetails(String branchName, List<Map<String, dynamic>> stocks) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          insetPadding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(20),
            constraints: const BoxConstraints(maxHeight: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$branchName - Stocks",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 3 / 2.2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: stocks.length,
                    itemBuilder: (context, index) {
                      final stock = stocks[index];
                      return _buildStockCard(stock);
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    icon: const Icon(Icons.close, color: Colors.white),
                    label: const Text("Close",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStockCard(Map<String, dynamic> stock) {
    Color statusColor;
    switch (stock['status']) {
      case 'Low Stock':
        statusColor = Colors.orange.shade700;
        break;
      case 'Out of Stock':
        statusColor = Colors.red.shade600;
        break;
      default:
        statusColor = Colors.green.shade700;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(2, 4))
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            stock['name'],
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14, height: 1.3),
          ),
          const SizedBox(height: 4),
          Text("Quantity: ${stock['quantity']}",
              style: const TextStyle(fontSize: 13)),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                stock['status'],
                style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
            ),
          )
        ],
      ),
    );
  }
}
