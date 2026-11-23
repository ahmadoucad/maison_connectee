import 'package:get_it/get_it.dart';
import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';
import 'package:maison_connectee/repository/home_repository.dart';
import 'package:maison_connectee/native/web_search.dart';
class HomePresenterImpl extends HomePresenter {
  final repository = GetIt.instance<HomeRepository>();
  final webSearch = GetIt.instance<WebSearch>();

  @override
  List<Device> get devices => repository.devices;

  @override
  String deviceName(Device device) {
    return device.number > 0 ? '${device.type.label} ${device.number}' : device.type.label;
  }

  @override
  Device getDevice(int id) {
    return devices.firstWhere((device) => device.id == id);
  }

  @override
  void switchDevice(Device device, bool on) {
    repository.update(id: device.id, on: on);
    notifyListeners();
  }

  @override
  void setLevel(int id, double level) {
    repository.update(id: id, level: level);
    notifyListeners();
  }

  @override
  void setPower(int id, int power) {
    repository.update(id: id, power: power);
    notifyListeners();
  }

  @override
  void setOutOfOrder(int id, bool outOfOrder) {
    repository.update(id: id, outOfOrder: outOfOrder);
    notifyListeners();
  }

  @override
  String levelText(Device device) {
    return '${device.level.round()}${device.type.levelUnit}';
  }

  @override
  Future<void> fixIt(Device device) {
    final query = switch (device.type) {
      DeviceType.lamp => 'led lamp ${device.power} lumens',
      DeviceType.heating => 'heating technician',
      DeviceType.shutter => 'shutter guarantee',
    };
    return webSearch.search(query);
  }
}