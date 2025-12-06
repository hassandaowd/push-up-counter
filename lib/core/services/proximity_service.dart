import 'package:proximity_sensor/proximity_sensor.dart';
import 'dart:async';

class ProximityService {
  Stream<bool> listen() {
    return ProximitySensor.events.map((event) => event > 0);
  }
}