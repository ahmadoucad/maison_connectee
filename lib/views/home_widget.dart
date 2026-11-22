import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/data/device_filter.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';
import 'package:maison_connectee/views/room_widget.dart';

class const HomeWidget({super.key}) extends StatefulWidget {
  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  DeviceFilter filter = DeviceFilter.values.first;

  @override
  Widget build(BuildContext context) {
    final homePresenter = context.watch<HomePresenter>();
    final devices = homePresenter.devices.where((device) => filter.accepts(device)).toList();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Text('My Home', style: Theme.of(context).textTheme.headlineLarge),
              DropdownMenu<DeviceFilter>(
                label: const Text('Filter'),
                initialSelection: filter,
                expandedInsets: EdgeInsets.zero,
                onSelected: (DeviceFilter? value) {
                  setState(() {
                    filter = value!;
                  });
                },
                dropdownMenuEntries: [
                  for (final entry in DeviceFilter.values)
                    DropdownMenuEntry<DeviceFilter>(value: entry, label: entry.label),
                ],
              ),
              Expanded(
                child: ListView(
                  children: [
                    for (final room in Room.values)
                      if (devices.any((device) => device.room == room))
                        RoomWidget(
                          room: room,
                          devices: devices.where((device) => device.room == room).toList(),
                        ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}