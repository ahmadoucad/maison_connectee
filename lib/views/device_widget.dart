import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';
import 'package:maison_connectee/views/device_icon_widget.dart';

class const DeviceWidget({super.key, required this.device}) extends StatelessWidget {
  final Device device;

  @override
  Widget build(BuildContext context) {
    final homePresenter = context.read<HomePresenter>();
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: device.id);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          spacing: 16,
          children: [
            DeviceIconWidget(device: device),
            Expanded(
              child: Text(homePresenter.deviceName(device), overflow: .ellipsis),
            ),
            Switch(
              value: device.on,
              onChanged: device.outOfOrder
                  ? null
                  : (bool value) {
                homePresenter.switchDevice(device, value);
              },
            ),
          ],
        ),
      ),
    );
  }
}