import 'package:flutter/material.dart';

class CuveControlWidget extends StatelessWidget {
  // Add a `const` constructor
  const CuveControlWidget({super.key});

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
              const Text(
                'Cuve Control',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 251, 251, 251), // Dark blue text
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: _turnOnCuve, // Add logic to turn on the cuve
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: const Color.fromARGB(255, 59, 242, 132), // Primary blue
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5, // Button shadow
                    ),
                    child: const Text(
                      'ON',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _turnOffCuve, // Add logic to turn off the cuve
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: const Color.fromARGB(255, 234, 44, 19), // Dark blue
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5, // Button shadow
                    ),
                    child: const Text(
                      'OFF',
                      style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 255, 255, 255)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Placeholder methods for cuve control logic
  void _turnOnCuve() {
    // Add logic to turn on the cuve
    print('Cuve turned ON');
  }

  void _turnOffCuve() {
    // Add logic to turn off the cuve
    print('Cuve turned OFF');
  }
}