import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';

class BranchQRScreen extends StatefulWidget {
  @override
  State<BranchQRScreen> createState() => _BranchQRScreenState();
}

class _BranchQRScreenState extends State<BranchQRScreen> {
  final TextEditingController farmerController = TextEditingController();
  final TextEditingController plantNameController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController varietyController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String? qrData;

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      dateController.text = DateFormat('dd-MM-yyyy').format(picked);
    }
  }

  void _generateQR() {
    if (farmerController.text.isEmpty ||
        plantNameController.text.isEmpty ||
        quantityController.text.isEmpty ||
        varietyController.text.isEmpty ||
        dateController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Please fill all required fields"),
            backgroundColor: Colors.redAccent),
      );
      return;
    }

    setState(() {
      qrData =
      "Farmer: ${farmerController.text}\n"
          "Plant: ${plantNameController.text}\n"
          "Qty: ${quantityController.text}\n"
          "Variety: ${varietyController.text}\n"
          "Date: ${dateController.text}\n"
          "Notes: ${notesController.text}";
    });
  }

  void _resetForm() {
    farmerController.clear();
    plantNameController.clear();
    quantityController.clear();
    varietyController.clear();
    dateController.clear();
    notesController.clear();
    setState(() => qrData = null);
  }

  Widget _buildField(
      TextEditingController controller,
      String label,
      IconData icon, {
        int maxLines = 1,
        bool dateField = false,
      }) {
    return GestureDetector(
      onTap: dateField ? _pickDate : null,
      child: AbsorbPointer(
        absorbing: dateField,
        child: TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.green),
            labelText: label,
            labelStyle: const TextStyle(fontWeight: FontWeight.w500),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.green.shade600,
        title: const Text(
          "🌿 QR Code Generator",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Product Information",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 18),

              _buildField(farmerController, "Farmer / Branch Name",
                  Icons.person_outline),
              const SizedBox(height: 14),

              _buildField(
                  plantNameController, "Plant Name", Icons.shopping_bag_outlined),
              const SizedBox(height: 14),

              _buildField(quantityController, "Quantity",
                  Icons.confirmation_number_outlined),
              const SizedBox(height: 14),

              _buildField(varietyController, "Variety",
                  Icons.category_outlined),
              const SizedBox(height: 14),

              _buildField(dateController, "Crop Date",
                  Icons.calendar_month_outlined,
                  dateField: true),
              const SizedBox(height: 14),

              _buildField(notesController, "Additional Notes",
                  Icons.notes_outlined,
                  maxLines: 3),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _generateQR,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Generate QR",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _resetForm,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.green),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Reset",
                          style: TextStyle(
                              color: Colors.green,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              if (qrData != null)
                Center(
                  child: Column(
                    children: [
                      QrImageView(
                        data: qrData!,
                        size: 200,
                        backgroundColor: Colors.white,
                      ),
                      const SizedBox(height: 8),
                      const Text("Scan the QR to view details",
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
