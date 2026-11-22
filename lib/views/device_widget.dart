import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';

class const DeviceWidget({super.key, required this.device}) extends StatelessWidget {
  final Device device;

  @override
  Widget build(BuildContext context) {
    final homePresenter = context.read<HomePresenter>();
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        spacing: 16,
        children: [
          Container(
            padding: const EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              color: device.outOfOrder ? colorScheme.error : colorScheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(device.type.image, width: 28, height: 28),
          ),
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
    );
  }
}