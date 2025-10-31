import 'package:flutter/material.dart';

class WeatherWidget extends StatelessWidget {
  // Add a `const` constructor
  const WeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10, // Add shadow
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15), // Rounded corners
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFB3E5FC), // Light blue
              Color(0xFF42A5F5), // Primary blue
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(15), // Match card's rounded corners
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Icon(
                Icons.wb_sunny, // Weather icon
                size: 50,
                color: Color(0xFFFFEB3B), // Sunny yellow for the sun icon
              ),
              const SizedBox(height: 10),
              const Text(
                'Weather Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 249, 251, 252), // Dark blue text
                ),
              ),
              const SizedBox(height: 10),
              const Center( // Center the temperature
                child: Text(
                  'Temperature: 25°C',
                  style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 248, 249, 249)), // Dark blue text
                ),
              ),
              const Text(
                'Condition: Sunny',
                style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 243, 244, 245)), // Dark blue text
              ),
            ],
          ),
        ),
      ),
    );
  }
}