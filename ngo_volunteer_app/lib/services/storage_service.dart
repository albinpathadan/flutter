import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  // Keys used to identify our data in local storage
  static const String _profileKey = 'volunteer_profile';
  static const String _eventsKey = 'joined_events';

  // --- 1. Volunteer Profile Methods ---
  
  static Future<void> saveProfile(Map<String, String> profile) async {
    final prefs = await SharedPreferences.getInstance();
    // Convert the dictionary to a JSON string before saving
    await prefs.setString(_profileKey, json.encode(profile));
  }

  static Future<Map<String, dynamic>?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final String? profileStr = prefs.getString(_profileKey);
    if (profileStr != null) {
      return json.decode(profileStr); // Convert back to a dictionary
    }
    return null;
  }

  // --- 2. Registered Events Methods ---

  static Future<void> joinEvent(Map<String, dynamic> event) async {
    final prefs = await SharedPreferences.getInstance();
    // Get existing events, or start an empty list if none exist
    List<String> eventsList = prefs.getStringList(_eventsKey) ?? [];
    
    // Check if user already joined this event to prevent duplicates
    bool alreadyJoined = eventsList.any((e) => json.decode(e)['id'] == event['id']);
    
    if (!alreadyJoined) {
      eventsList.add(json.encode(event));
      await prefs.setStringList(_eventsKey, eventsList);
    }
  }

  static Future<List<Map<String, dynamic>>> getJoinedEvents() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> eventsList = prefs.getStringList(_eventsKey) ?? [];
    
    return eventsList.map((e) => json.decode(e) as Map<String, dynamic>).toList();
  }
}