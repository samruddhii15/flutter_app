import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';

class QRCodeScreen extends StatefulWidget {
  const QRCodeScreen({super.key});

  @override
  State<QRCodeScreen> createState() => _QRCodeScreenState();
}

class _QRCodeScreenState extends State<QRCodeScreen> {
  final TextEditingController farmerNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController varietyController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String? qrData;

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        dateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  void _generateQR() {
    if (farmerNameController.text.isEmpty ||
        locationController.text.isEmpty ||
        productNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all mandatory fields."),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      qrData =
      "Farmer: ${farmerNameController.text}\n"
          "Location: ${locationController.text}\n"
          "Product: ${productNameController.text}\n"
          "Variety: ${varietyController.text}\n"
          "Date: ${dateController.text}\n"
          "Notes: ${notesController.text}";
    });
  }

  void _resetForm() {
    farmerNameController.clear();
    locationController.clear();
    productNameController.clear();
    varietyController.clear();
    dateController.clear();
    notesController.clear();
    setState(() => qrData = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green[600],
        title: const Text(
          "🌿 QR Code Generator",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Container(
            width: 420,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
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
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                _buildTextField(farmerNameController, "Farmer Name",
                    "Enter farmer name", Icons.person_outline),
                _buildTextField(locationController, "Location",
                    "Enter farm location", Icons.location_on_outlined),
                _buildTextField(productNameController, "Product Name",
                    "e.g., Tomato, Rice, Wheat", Icons.shopping_bag_outlined),
                _buildTextField(varietyController, "Variety",
                    "e.g., Hybrid, Organic", Icons.category_outlined),

                GestureDetector(
                  onTap: () => _pickDate(context),
                  child: AbsorbPointer(
                    child: _buildTextField(dateController, "Crop Date",
                        "dd-mm-yyyy", Icons.calendar_today_outlined),
                  ),
                ),

                _buildTextField(notesController, "Additional Notes",
                    "Any additional info about product...",
                    Icons.notes_outlined,
                    maxLines: 3),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _generateQR,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          "Generate QR",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _resetForm,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.green),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          "Reset",
                          style:
                          TextStyle(color: Colors.green, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                if (qrData != null)
                  Center(
                    child: Column(
                      children: [
                        QrImageView(
                          data: qrData!,
                          version: QrVersions.auto,
                          size: 200,
                          backgroundColor: Colors.white,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "📱 Scan this QR to view product details",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      String hint, IconData icon,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.green),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
