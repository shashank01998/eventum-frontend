import 'package:components/common_widget/logo_app_bar.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class EventDetailsPage extends StatelessWidget {
  final String? eventId;
  
  const EventDetailsPage({super.key, this.eventId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: AppBar(
        title: const LogoAppBar(),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Event Details Page',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text('Event ID: ${eventId ?? "Not specified"}'),
            const SizedBox(height: 20),
            const Text('This page is under construction'),
            const SizedBox(height: 20),
            const Text('API configured for: http://3.231.219.177:5000/api/'),
          ],
        ),
      ),
    );
  }
}
