import 'package:flutter/material.dart';

class BranchStockScreen extends StatefulWidget {
  const BranchStockScreen({super.key});

  @override
  State<BranchStockScreen> createState() => _BranchStockScreenState();
}

class _BranchStockScreenState extends State<BranchStockScreen> {
  List<Map<String, dynamic>> stockData = [
    {
      "name": "Snake Plant",
      "id": "PL-301",
      "qty": 32,
      "status": "Thriving",
      "updated": "2025-11-08"
    },
    {
      "name": "Fiddle Leaf Fig",
      "id": "PL-118",
      "qty": 6,
      "status": "Watch",
      "updated": "2025-11-06"
    }
  ];

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController idCtrl = TextEditingController();
  final TextEditingController qtyCtrl = TextEditingController();

  String selectedStatus = "Thriving";
  List<String> statusList = ["Thriving", "Watch", "Low", "Critical"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Stock Management"),
        backgroundColor: Colors.green,
        elevation: 3,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ...stockData.map((item) => buildStockCard(item)).toList(),
            const SizedBox(height: 20),
            buildAddNewStockSection(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildStockCard(Map item) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item["name"],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    item["status"],
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),
          Text(item["id"], style: const TextStyle(color: Colors.black54)),

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Qty ${item["qty"]}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                "Updated ${item["updated"]}",
                style: const TextStyle(color: Colors.black45),
              ),
            ],
          ),

          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ActionButton(text: "Update", onTap: () {}),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ActionButton(text: "Add Stock", onTap: () {}),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget buildAddNewStockSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Add new plant to branch",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(child: inputField(nameCtrl, "Plant name")),
              const SizedBox(width: 10),
              Expanded(child: inputField(idCtrl, "Plant ID")),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(child: inputField(qtyCtrl, "Quantity")),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField(
                  value: selectedStatus,
                  items: statusList.map((e) =>
                      DropdownMenuItem(value: e, child: Text(e))
                  ).toList(),
                  onChanged: (v) => setState(() => selectedStatus = v!),
                  decoration: inputDecoration("Status"),
                ),
              )
            ],
          ),

          const SizedBox(height: 20),
          ActionButton(
            text: "Save New",
            onTap: () {
              setState(() {
                stockData.add({
                  "name": nameCtrl.text,
                  "id": idCtrl.text,
                  "qty": int.tryParse(qtyCtrl.text) ?? 0,
                  "status": selectedStatus,
                  "updated": "2025-11-14"
                });
              });

              nameCtrl.clear();
              idCtrl.clear();
              qtyCtrl.clear();
            },
          )
        ],
      ),
    );
  }

  Widget inputField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      decoration: inputDecoration(label),
    );
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.black54),
      filled: true,
      fillColor: Colors.green.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const ActionButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
