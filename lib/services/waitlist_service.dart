import 'package:flutter/foundation.dart';
import 'package:renters_landing_page_tsr/supabase/supabase_config.dart';

/// Service for managing renter waitlist registrations
class WaitlistService {
  /// Register a new user to the renter waitlist
  /// Throws an exception if registration fails
  static Future<void> registerWaitlist({
    required String name,
    required String email,
    required String suburb,
    String? phone,
  }) async {
    try {
      await SupabaseService.insert(
        'renter_waitlist',
        {
          'name': name.trim(),
          'email': email.trim().toLowerCase(),
          'suburb': suburb.trim(),
          'phone': phone?.trim(),
        },
      );
      debugPrint('Renter waitlist registration successful for: $email');
    } catch (e) {
      debugPrint('Failed to register to renter waitlist: $e');
      // Check if it's a duplicate email error
      if (e.toString().contains('duplicate') || e.toString().contains('unique')) {
        throw Exception('This email is already registered on the waitlist.');
      }
      throw Exception('Failed to register. Please try again later.');
    }
  }

  /// Get all renter waitlist registrations (requires authentication)
  static Future<List<Map<String, dynamic>>> getAllRegistrations() async {
    try {
      return await SupabaseService.select(
        'renter_waitlist',
        orderBy: 'created_at',
        ascending: false,
      );
    } catch (e) {
      debugPrint('Failed to fetch renter waitlist registrations: $e');
      throw Exception('Failed to load registrations.');
    }
  }

  /// Check if an email is already registered in the renter waitlist
  static Future<bool> isEmailRegistered(String email) async {
    try {
      final result = await SupabaseService.selectSingle(
        'renter_waitlist',
        filters: {'email': email.trim().toLowerCase()},
      );
      return result != null;
    } catch (e) {
      debugPrint('Failed to check email registration: $e');
      return false;
    }
  }
}
