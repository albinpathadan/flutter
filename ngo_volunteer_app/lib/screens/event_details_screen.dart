import 'package:flutter/material.dart';
import '../services/storage_service.dart'; // <-- 1. New Import

class EventDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Event Details"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Name
            Text(
              event['name'],
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // NGO Name
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'By ${event['ngo']}',
                style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),

            // Date & Location Info
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today, color: Colors.blueAccent),
              title: const Text("Date & Time"),
              subtitle: Text(event['date']),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.location_on, color: Colors.blueAccent),
              title: const Text("Location"),
              subtitle: Text(event['location']),
            ),
            const Divider(height: 30),

            // Description
            const Text(
              "About the Event",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              event['description'],
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),

            // Requirements
            const Text(
              "Volunteer Requirements",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "• Must be 18 years or older\n• Bring your own water bottle\n• Wear comfortable athletic shoes\n• No prior experience needed",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 40),

            // Join Event Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                // <-- 2. Added 'async' here
                onPressed: () async { 
                  
                  // <-- 3. Actually saving the event to local storage
                  await StorageService.joinEvent(event);

                  // Make sure the widget is still on screen before showing the snackbar
                  if (!context.mounted) return;
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Successfully joined ${event['name']}!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  // Return to the previous screen
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Join Event",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}