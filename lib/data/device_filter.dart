import 'device.dart';

class DeviceFilter(final String label, final Room? room, final DeviceType? type) {
  bool accepts(Device device) {
    return (room == null || device.room == room) && (type == null || device.type == type);
  }

  static final List<DeviceFilter> values = [
    DeviceFilter('All', null, null),
    for (final room in Room.values) DeviceFilter(room.label, room, null),
    for (final type in DeviceType.values) DeviceFilter(type.pluralLabel, null, type),
  ];
}