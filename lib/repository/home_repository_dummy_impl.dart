import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/repository/home_repository.dart';

class HomeRepositoryDummyImpl implements HomeRepository {
  @override
  List<Device> devices = [
    Device(1, Room.kitchen, DeviceType.lamp, 1, true, false, 50, 2500),
    Device(2, Room.kitchen, DeviceType.lamp, 2, false, false, 50, 800),
    Device(3, Room.kitchen, DeviceType.shutter, 0, true, false, 0, 0),
    Device(4, Room.kitchen, DeviceType.heating, 0, true, false, 17, 3000),
    Device(5, Room.livingRoom, DeviceType.lamp, 0, true, false, 70, 1500),
    Device(6, Room.livingRoom, DeviceType.shutter, 1, false, true, 0, 0),
    Device(7, Room.livingRoom, DeviceType.shutter, 2, true, false, 30, 0),
    Device(8, Room.livingRoom, DeviceType.heating, 0, true, false, 19, 2000),
    Device(9, Room.bathroom, DeviceType.lamp, 0, false, false, 100, 600),
    Device(10, Room.bathroom, DeviceType.shutter, 0, false, false, 100, 0),
    Device(11, Room.bathroom, DeviceType.heating, 0, true, false, 22, 1000),
    Device(12, Room.bedroom, DeviceType.lamp, 0, false, false, 40, 800),
    Device(13, Room.bedroom, DeviceType.shutter, 0, true, false, 100, 0),
    Device(14, Room.bedroom, DeviceType.heating, 0, true, false, 17, 1500),
  ];

  @override
  void update({required int id, bool? on, bool? outOfOrder, double? level, int? power}) {
    devices = devices.map((oldDevice) {
      if (oldDevice.id == id) {
        return Device.copy(oldDevice, on: on, outOfOrder: outOfOrder, level: level, power: power);
      }
      return oldDevice;
    }).toList();
  }
}