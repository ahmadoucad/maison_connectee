import 'package:material_ui/material_ui.dart';
import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/views/device_widget.dart';

class const RoomWidget({super.key, required this.room, required this.devices}) extends StatelessWidget {
  final Room room;
  final List<Device> devices;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(room.label, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            for (final device in devices) DeviceWidget(device: device),
          ],
        ),
      ),
    );
  }
}