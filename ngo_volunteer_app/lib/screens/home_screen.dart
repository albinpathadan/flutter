import 'package:flutter/material.dart';
import '../widgets/event_card.dart';
import '../widgets/loading_widget.dart'; // <-- 1. Import our new widget
import 'event_details_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> _events = [];
  List<Map<String, dynamic>> _filteredEvents = [];
  
  // State tracking variables for Task 10
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _fetchEventsFromAPI();
  }

  // Simulating an API Fetch with Loading and Error handling
  Future<void> _fetchEventsFromAPI() async {
    // Reset states when starting a fetch
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      // Simulate a 2-second network delay
      await Future.delayed(const Duration(seconds: 2));

      /* * TEST THE ERROR SCREEN: 
       * Uncomment the line below to force the app to fail and show the Retry button
       */
      // throw Exception('Simulated Network Failure');

      final dummyData = [
        {
          'id': '1',
          'name': 'Tech Literacy Bootcamp',
          'date': 'Oct 15, 2026 • 10:00 AM',
          'location': 'Angamaly Community Center',
          'slots': 5,
          'description': 'Help teach basic computer and internet skills to senior citizens.',
          'ngo': 'Digital Kerala Foundation'
        },
        {
          'id': '2',
          'name': 'Local Park Restoration',
          'date': 'Oct 18, 2026 • 07:00 AM',
          'location': 'Puliyanam Grounds',
          'slots': 12,
          'description': 'Join us for a morning of planting trees and clearing debris to restore our local park.',
          'ngo': 'Green Earth Initiative'
        },
        {
          'id': '3',
          'name': 'Youth Sports Drive',
          'date': 'Oct 22, 2026 • 04:00 PM',
          'location': 'Ernakulam Town Hall',
          'slots': 8,
          'description': 'Volunteer to referee and organize a weekend football tournament for local youth.',
          'ngo': 'Active Minds Sports Club'
        },
      ];

      // Update UI with data
      setState(() {
        _events = dummyData;
        _filteredEvents = dummyData;
        _isLoading = false;
      });

    } catch (error) {
      // If anything fails, catch it and show the error state
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  void _runFilter(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = _events;
    } else {
      results = _events.where((event) =>
          event['name'].toLowerCase().contains(enteredKeyword.toLowerCase()) ||
          event['location'].toLowerCase().contains(enteredKeyword.toLowerCase())
      ).toList();
    }
    setState(() {
      _filteredEvents = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Upcoming Events'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: _buildBody(), // Moved the body logic to a separate function for clean code
    );
  }

  // Helper method to decide what to show on the screen
  Widget _buildBody() {
    // 1. Show Loading State
    if (_isLoading) {
      return const LoadingWidget(message: 'Fetching events...');
    }

    // 2. Show Error State (Task 10 Requirements)
    if (_hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 60, color: Colors.redAccent),
            const SizedBox(height: 16),
            const Text(
              'Unable to load data.\nPlease try again.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _fetchEventsFromAPI, // Clicking this runs the fetch function again
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: const Text('Retry', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      );
    }

    // 3. Show Success State (The normal list)
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            onChanged: (value) => _runFilter(value),
            decoration: InputDecoration(
              labelText: 'Search events or locations...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: _filteredEvents.isNotEmpty
                ? ListView.builder(
                    itemCount: _filteredEvents.length,
                    itemBuilder: (context, index) {
                      final event = _filteredEvents[index];
                      return EventCard(
                        eventName: event['name'],
                        date: event['date'],
                        location: event['location'],
                        availableSlots: event['slots'],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EventDetailsScreen(event: event),
                            ),
                          );
                        },
                      );
                    },
                  )
                : const Center(
                    child: Text(
                      'No events found. Try a different search.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}