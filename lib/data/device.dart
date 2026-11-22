enum Room {
  kitchen('Kitchen'),
  livingRoom('Living room'),
  bathroom('Bathroom'),
  bedroom('Bedroom');

  const Room(this.label);
  final String label;
}

enum DeviceType {
  lamp('Lamp', 'Lamps', 'assets/images/lightbulb_2.png', 100, '%', 'Light (lumens)'),
  shutter('Shutter', 'Shutters', 'assets/images/blinds.png', 100, '% closed', null),
  heating('Heating', 'Heatings', 'assets/images/nest_true_radiant.png', 25, '°C', 'Power (W)');

  const DeviceType(this.label, this.pluralLabel, this.image, this.maxLevel, this.levelUnit, this.powerLabel);
  final String label;
  final String pluralLabel;
  final String image;
  final double maxLevel;
  final String levelUnit;
  final String? powerLabel;
}

class Device(final int id, final Room room, final DeviceType type, final int number, final bool on, final bool outOfOrder, final double level, final int power) {
  Device.copy(Device device, {bool? on, bool? outOfOrder, double? level, int? power})
      : this(device.id, device.room, device.type, device.number, on ?? device.on, outOfOrder ?? device.outOfOrder, level ?? device.level, power ?? device.power);
}