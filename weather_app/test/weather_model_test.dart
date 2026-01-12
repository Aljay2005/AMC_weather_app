import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather_model.dart'; // Adjust the import path as necessary

void main() {
  group('Weather.fromJson', () {
    test('parses a valid JSON payload for Manila correctly', () {
      // A realistic JSON sample for Manila from the OpenWeatherMap API.
      // This sample represents a possible response for the current weather.
      const jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 804,
            "main": "Clouds",
            "description": "overcast clouds",
            "icon": "04n"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 299.15,
          "feels_like": 303.15,
          "temp_min": 299.15,
          "temp_max": 299.15,
          "pressure": 1011,
          "humidity": 84,
          "sea_level": 1011,
          "grnd_level": 1010
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.1,
          "deg": 190
        },
        "clouds": {
          "all": 90
        },
        "dt": 1673540400,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673475300,
          "sunset": 1673516100
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Create a Weather object using the fromJson factory
      final weather = Weather.fromJson(jsonMap);

      // 3. Verify that the Weather object has the correct properties
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 299.15); // Temperature is often in Kelvin by default
      expect(weather.mainCondition, 'Clouds');
      expect(weather.humidity, 84);
      expect(weather.windSpeed, 2.1);
    });
  });
}