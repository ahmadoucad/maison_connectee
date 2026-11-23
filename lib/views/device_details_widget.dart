import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';
import 'package:maison_connectee/views/device_icon_widget.dart';

class const DeviceDetailsWidget({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)!.settings.arguments as int;
    final homePresenter = context.watch<HomePresenter>();
    final device = homePresenter.getDevice(id);
    final powerLabel = device.type.powerLabel;
    return Scaffold(
      appBar: AppBar(
        title: Text('${device.room.label} - ${homePresenter.deviceName(device)}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Row(
                children: [
                  DeviceIconWidget(device: device),
                  Expanded(
                    child: Slider(
                      value: device.level,
                      max: device.type.maxLevel,
                      divisions: device.type.maxLevel.round(),
                      label: homePresenter.levelText(device),
                      onChanged: device.outOfOrder
                          ? null
                          : (double value) {
                        homePresenter.setLevel(id, value);
                      },
                    ),
                  ),
                  Text(homePresenter.levelText(device)),
                ],
              ),
              if (powerLabel != null)
                TextFormField(
                  initialValue: '${device.power}',
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (text) {
                    try {
                      homePresenter.setPower(id, int.parse(text));
                    } on FormatException {
                      return;
                    }
                  },
                  decoration: InputDecoration(label: Text(powerLabel), filled: true),
                ),
              Row(
                children: [
                  Checkbox(
                    value: device.outOfOrder,
                    onChanged: (bool? value) {
                      homePresenter.setOutOfOrder(id, value!);
                    },
                  ),
                  const Expanded(child: Text('Out of order')),
                  FilledButton(
                    onPressed: device.outOfOrder
                        ? () {
                      homePresenter.fixIt(device);
                    }
                        : null,
                    child: const Text('Fix it'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}