import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketpop/presentation/navigation/app_routes.dart';

Drawer buildDrawer() {
  return Drawer(
    child: Container(
      width: 247, // Set width
      height: 812, // Set height
      decoration: BoxDecoration(
        color: Color(0xFFFFFEF3), // Set background color
        borderRadius: BorderRadius.circular(3.51598), // Rounded corners
      ),
      child: Column(
        children: [
          const SizedBox(height: 60),
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.of(Get.context!).pop(),
            ),
          ),
          const Text(
            'Filter',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.event),
            title: const Text('Events'),
            onTap: () {
              // TODO: Add Events filter logic
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Coordinator'),
            onTap: () {
              // TODO: Add Coordinator filter logic
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Date'),
            onTap: () {
              // TODO: Add Date filter logic
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.location_on),
            title: const Text('Location'),
            onTap: () {
              // TODO: Add Location filter logic
              Get.toNamed(AppRoutes.location);
            },
          ),
          const Divider(),
        ],
      ),
    ),
  );
}

Drawer buildEndDrawer() {
  return Drawer(
    child: Container(
      width: 247, // Set width
      height: 812, // Set height
      decoration: BoxDecoration(
        color: Color(0xFFFFFEF3), // Set background color
        borderRadius: BorderRadius.circular(3.51598), // Rounded corners
      ),
      child: Column(
        children: [
          const SizedBox(height: 60),
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.of(Get.context!).pop(),
            ),
          ),
          const Text(
            'Menu',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              // TODO: Add Home navigation
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text('Booking Calendar'),
            onTap: () {
              // TODO: Add Booking Calendar navigation
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: const Text('Reminders'),
            onTap: () {
              // TODO: Add Reminders navigation
              Get.toNamed(AppRoutes.reminders);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.monetization_on),
            title: const Text('Finances'),
            onTap: () {
              // TODO: Add Finances navigation
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Booking History'),
            onTap: () {
              // TODO: Add Booking History navigation
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.feedback),
            title: const Text('Feedback'),
            onTap: () {
              // TODO: Add Feedback navigation
              Get.toNamed(AppRoutes.feedback);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              // TODO: Add Settings navigation
            },
          ),
          const Divider(),
        ],
      ),
    ),
  );
}
