import 'package:flutter/material.dart';

void main() {
  runApp(const BarcodeScannerApp());
}

class BarcodeScannerApp extends StatelessWidget {
  const BarcodeScannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Barcode Scanner Notifications',
      home: const BarcodeNotificationsScreen(),
    );
  }
}

class BarcodeNotificationsScreen extends StatelessWidget {
  const BarcodeNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4FC3F7), // Light blue header
        title: const Text(
          "Barcode Scanner Notifications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: const Icon(Icons.qr_code_scanner, color: Colors.white),
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Card 1: Scan Initiated
          _buildNotificationCard(
            icon: Icons.qr_code_2,
            title: "Scan Initiated",
            subtitle: "(Immediately)",
            description: "Get notified when the scan process starts.",
          ),

          // Card 2: Barcode Detected
          _buildNotificationCard(
            icon: Icons.document_scanner,
            title: "Barcode Detected",
            subtitle: "(Next Update)",
            description: "Alert when a barcode is detected successfully.",
          ),

          // Card 3: Data Processing
          _buildNotificationCard(
            icon: Icons.settings_suggest,
            title: "Data Processing",
            subtitle: "(Processing)",
            description: "Notification when the scanned data is being processed.",
          ),

          // Card 4: Scan Completed
          _buildNotificationCard(
            icon: Icons.check_circle,
            title: "Scan Completed",
            subtitle: "(Upon Completion)",
            description: "Final alert when the scanned data is ready.",
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(10),
              child: Icon(icon, size: 36, color: Colors.blueAccent),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.grey, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue.shade400,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              icon: const Icon(Icons.notifications_active, size: 16),
              label: const Text(
                "Set Alert",
                style: TextStyle(fontSize: 13, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
