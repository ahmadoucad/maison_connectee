import '../data/device.dart';

abstract class HomeRepository {
  abstract List<Device> devices;
  void update({required int id, bool? on, bool? outOfOrder, double? level, int? power});
}