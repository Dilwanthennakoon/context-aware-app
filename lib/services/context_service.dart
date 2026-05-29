import '../models/device_state.dart';
import '../models/mindful_zone.dart';

class ContextService {
  MindfulZone getCurrentZone() {
    // Mock: always return Park
    return MindfulZone(name: "Park");
  }

  DeviceState getDeviceState() {
    return DeviceState(isMoving: true);
  }
}
