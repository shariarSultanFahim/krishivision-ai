import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Header with time or notification
              const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Placeholder for top icon row and time
                  Icon(Icons.notifications_none, color: Colors.grey),
                  SizedBox(width: 8),
                  Text('9:41', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              const SizedBox(height: 20),
              // Weather Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A6E3F),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Dhaka', style: TextStyle(color: Colors.white70, fontSize: 16)),
                        SizedBox(height: 8),
                        Text('32°C', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Text('High Humidity', style: TextStyle(color: Colors.white70, fontSize: 16)),
                      ],
                    ),
                    const Icon(Icons.cloud, color: Colors.white, size: 60), // Placeholder for weather icon
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // Central Scan Button
              Center(
                child: InkWell(
                  onTap: () {
                    // Navigate to scan screen
                    context.push('/scan');
                  },
                  child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A6E3F).withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        height: 70,
                        width: 70,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2A6E3F),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.document_scanner_outlined, color: Colors.white, size: 30),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Recent Scans',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2A6E3F)),
              ),
              const SizedBox(height: 16),
              // Recent Scans List
              Expanded(
                child: ListView(
                  children: [
                    _buildRecentScanItem('Potato Late Blight', 'Today', Colors.brown),
                    _buildRecentScanItem('Rice Blast', 'Yesterday', Colors.yellow),
                    _buildRecentScanItem('Tomato Late Blight', 'Jan 15', Colors.red),
                    _buildRecentScanItem('Tea Red Rust', 'Jan 17', Colors.orange),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentScanItem(String title, String date, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A6E3F), // Green block
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.image, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
              Text(date, style: const TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}
