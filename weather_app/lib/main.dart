import 'package:flutter/material.dart';
import 'package:weather_app/screens/weather_screen.dart';

// The main function is the entry point for the application.
void main() {
  // runApp inflates the given widget and attaches it to the screen.
  runApp(const MyApp());
}

// MyApp is the root widget of your application.
class MyApp extends StatelessWidget {
  // The constructor for the MyApp widget.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is a convenience widget that wraps a number of widgets
    // that are commonly required for material design applications.
    return MaterialApp(
      // The title of the application, used by the device's task manager.
      title: 'Weather App',
      // The theme data for the application.
      theme: ThemeData(
        // This sets the primary color swatch for the application.
        primarySwatch: Colors.blue,
        // This enables the Material 3 design.
        useMaterial3: true,
      ),
      // This removes the "debug" banner from the top-right corner.
      debugShowCheckedModeBanner: false,
      // The home property sets the default route of the app.
      // WeatherScreen will handle its own state and data fetching.
      home: const WeatherScreen(), // This line remains the same.
    );
  }
}