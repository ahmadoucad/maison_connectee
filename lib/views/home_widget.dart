import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:maison_connectee/data/device.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';
import 'package:maison_connectee/views/room_widget.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final homePresenter = context.watch<HomePresenter>();
    final devices = homePresenter.devices;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Text('My Home', style: Theme.of(context).textTheme.headlineLarge),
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