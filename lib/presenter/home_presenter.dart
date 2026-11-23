import 'package:flutter/foundation.dart';
import '../data/device.dart';

abstract class HomePresenter extends ChangeNotifier {
  String deviceName(Device device);
  List<Device> get devices;
  Device getDevice(int id);
  void switchDevice(Device device, bool on);
  void setLevel(int id, double level);
  void setPower(int id, int power);
  void setOutOfOrder(int id, bool outOfOrder);
  String levelText(Device device);
  Future<void> fixIt(Device device);
}