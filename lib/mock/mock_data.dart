import '../models/translation.dart';

class MockData {
  static const liveTranslations = [
    Translation(sign: 'Hello', speech: 'Hello', confidence: 94, time: 'Now'),
    Translation(
      sign: 'I need assistance',
      speech: 'I need assistance',
      confidence: 91,
      time: '2 mins ago',
    ),
    Translation(
      sign: 'Thank you',
      speech: 'Thank you',
      confidence: 96,
      time: 'Yesterday',
      group: 'Yesterday',
    ),
    Translation(
      sign: 'Can you help me?',
      speech: 'Can you help me?',
      confidence: 89,
      time: 'Morning Session',
      group: 'Morning Session',
    ),
    Translation(
      sign: 'Where is the hospital?',
      speech: 'Where is the hospital?',
      confidence: 87,
      time: 'Saved',
      group: 'Saved',
    ),
  ];

  static const device = DeviceStatus(
    battery: 82,
    firmware: 'SV-G1 1.4.2',
    sensorHealth: 97,
    calibration: 92,
  );

  static const emergencyActions = [
    ('Need Medical Help', 'Share urgent medical message', 'Medical'),
    ('Need Assistance', 'Ask nearby people for help', 'Assist'),
    ('Call Family', 'Notify trusted contact', 'Family'),
    ('Share Location', 'Send current location', 'Location'),
  ];
}
