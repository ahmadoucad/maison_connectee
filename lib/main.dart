import 'package:material_ui/material_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:maison_connectee/presenter/home_presenter.dart';
import 'package:maison_connectee/presenter/home_presenter_impl.dart';
import 'package:maison_connectee/repository/home_repository.dart';
import 'package:maison_connectee/repository/home_repository_dummy_impl.dart';
import 'package:maison_connectee/views/home_widget.dart';
import 'package:maison_connectee/views/device_details_widget.dart';
import 'package:maison_connectee/native/web_search.dart';
import 'package:maison_connectee/native/web_search_url_launcher_impl.dart';
void main() {
  GetIt.instance.registerSingleton<HomeRepository>(HomeRepositoryDummyImpl());
  GetIt.instance.registerSingleton<WebSearch>(WebSearchUrlLauncherImpl());
  runApp(ChangeNotifierProvider<HomePresenter>(
      create: (context) => HomePresenterImpl(),
      child: const MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Home',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomeWidget(),
        '/details': (context) => const DeviceDetailsWidget(),
      },
    );
  }
}