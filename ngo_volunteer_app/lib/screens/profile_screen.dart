import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Variables to hold our retrieved local storage data
  Map<String, dynamic>? _profile;
  List<Map<String, dynamic>> _joinedEvents = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // Fetch the data from our StorageService
  Future<void> _loadUserData() async {
    final profile = await StorageService.getProfile();
    final events = await StorageService.getJoinedEvents();

    // Update the UI with the fetched data
    setState(() {
      _profile = profile;
      _joinedEvents = events;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show a loading spinner while we grab data from the hard drive
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Volunteer Profile Card ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.blueAccent,
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    // Display Data with a fallback just in case it's null
                    Text(
                      _profile?['name'] ?? 'Guest Volunteer',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.email, size: 16, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(_profile?['email'] ?? 'No email provided'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.phone, size: 16, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(_profile?['mobile'] ?? 'No number provided'),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Task 9 Requirement: Edit Profile Option
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Edit Profile coming soon!')),
                        );
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Profile'),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // --- 2. Events Joined Section ---
            const Text(
              'Events Joined',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // If the list is empty, show a friendly message. Otherwise, list the events.
            _joinedEvents.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        'You have not joined any events yet.',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true, // Required when putting a ListView inside a SingleChildScrollView
                    physics: const NeverScrollableScrollPhysics(), // Disables inner scrolling
                    itemCount: _joinedEvents.length,
                    itemBuilder: (context, index) {
                      final event = _joinedEvents[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const Icon(Icons.check_circle, color: Colors.green),
                          title: Text(
                            event['name'], 
                            style: const TextStyle(fontWeight: FontWeight.bold)
                          ),
                          subtitle: Text('${event['date']} • ${event['location']}'),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}