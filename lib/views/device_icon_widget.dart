import 'package:material_ui/material_ui.dart';
import 'package:maison_connectee/data/device.dart';

class const DeviceIconWidget({super.key, required this.device}) extends StatelessWidget {
  final Device device;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(6.0),
      decoration: BoxDecoration(
        color: device.outOfOrder ? colorScheme.error : colorScheme.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Image.asset(device.type.image, width: 28, height: 28),
    );
  }
}