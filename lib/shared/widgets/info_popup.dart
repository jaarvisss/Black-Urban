import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class InfoPopup extends StatelessWidget {
  final String title;
  final String content;

  const InfoPopup({
    super.key,
    required this.title,
    required this.content,
  });

  static void show(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) => InfoPopup(title: title, content: content),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 800),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 40,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 32, 24, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.h2.copyWith(fontSize: 28),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded, size: 28),
                    color: AppColors.black.withOpacity(0.5),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content,
                      style: AppTextStyles.bodyLarge.copyWith(
                        height: 1.8,
                        color: AppColors.black.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            // Footer
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text('Close'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.black,
                      foregroundColor: AppColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Understood'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().scale(
            duration: 400.ms,
            curve: Curves.easeOutBack,
            begin: const Offset(0.8, 0.8),
          ).fadeIn(duration: 300.ms),
    );
  }
}

class InfoContent {
  static const String aboutUs = """
Urban Taxi Ride is a pioneering intercity shared taxi service committed to transforming how people travel between cities in Maharashtra. 

Our mission is to provide safe, reliable, and affordable transportation solutions for everyone—from students and daily commuters to senior citizens and working professionals. 

Key Highlights:
• Specialized Intercity Focus: Expertly handled routes across Maharashtra.
• Safety First: All drivers are verified and trained for long-distance travel.
• Shared Economy: Reducing travel costs while maintaining premium comfort.
• Technology Driven: Real-time tracking and seamless booking experience.

At Urban Black, we believe that premium travel should not be a luxury. We are dedicated to maintaining the highest standards of hospitality and punctuality on every journey.
""";

  static const String terms = """
1. Acceptance of Terms
By using the Urban Taxi Ride platform, you agree to comply with and be bound by these Terms and Conditions.

2. User Eligibility
You must be at least 18 years old to create an account and book rides.

3. Booking and Payments
• Bookings are subject to vehicle availability.
• Fares are calculated based on distance and route.
• Full payment or a booking deposit may be required at the time of reservation.

4. User Conduct
Users must maintain appropriate behavior during rides. Any damage to the vehicle or harassment of drivers will result in immediate termination of the service without refund.

5. Liability
Urban Taxi Ride acts as a facilitator between users and drivers. While we ensure high standards, we are not liable for delays caused by traffic, weather, or road conditions.

6. Modifications
We reserve the right to update these terms at any time. Continued use of the service constitutes acceptance of the new terms.
""";

  static const String privacy = """
Your privacy is our priority. This Privacy Policy explains how we collect and use your information.

Data Collection:
• Profile Information: Name, phone number, and email.
• Location Data: We track your location to provide accurate pickup and trip monitoring.
• Payment Info: Encrypted thru our secure payment gateways.

Data Usage:
• To facilitate bookings and provide customer support.
• To improve our app's performance and user experience.
• To send important trip updates and occasional promotional offers.

Data Security:
We implement industry-standard encryption and security measures to protect your data from unauthorized access. We do not sell your personal information to third parties.
""";

  static const String refund = """
At Urban Taxi Ride, we aim for total customer satisfaction. Here is our policy regarding cancellations and refunds:

Cancellations:
• Cancellation more than 4 hours before pickup: Full Refund.
• Cancellation between 1-4 hours before pickup: 50% Cancellation Fee applies.
• Cancellation less than 1 hour before pickup: No Refund.

Refund Process:
• Approved refunds will be processed back to the original payment method.
• Processing time typically takes 5-7 business days depending on your bank.

In case of vehicle breakdown or service failure on our part, a full refund or an alternative vehicle will be provided immediately.
""";

  static const String faq = """
Q: How do I book a ride?
A: Simply open the app, enter your pickup and drop-off locations, select your ride type, and confirm booking.

Q: Is it safe to travel at night?
A: Absolutely. All our rides are monitored in real-time, and our drivers are verified professionals.

Q: Can I share my ride?
A: Yes, we specialize in shared intercity rides, which helps reduce costs and environmental impact.

Q: What payment methods are accepted?
A: We accept all major Credit/Debit cards, UPI, and Digital Wallets.

Q: How do I contact my driver?
A: Once a driver is assigned, their contact details will appear in your app.

Q: Are the vehicles sanitized?
A: Yes, we maintain strict hygiene protocols and sanitize all vehicles regularly.
""";
}
