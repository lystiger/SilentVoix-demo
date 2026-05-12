class Translation {
  const Translation({
    required this.sign,
    required this.speech,
    required this.confidence,
    required this.time,
    this.group = 'Today',
  });

  final String sign;
  final String speech;
  final int confidence;
  final String time;
  final String group;
}

class DeviceStatus {
  const DeviceStatus({
    required this.battery,
    required this.firmware,
    required this.sensorHealth,
    required this.calibration,
  });

  final int battery;
  final String firmware;
  final int sensorHealth;
  final int calibration;
}
