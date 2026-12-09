import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_router.dart';
import 'repositories/fake_sensor_repository.dart';
import 'repositories/sensor_repository.dart';
import 'viewmodels/dashboard_view_model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<SensorRepository>(
          create: (_) => FakeSensorRepository(),
        ),
        ChangeNotifierProvider(
          create: (context) => DashboardViewModel(
            repository: context.read<SensorRepository>(),
          )..load(),
        ),
      ],
      child: MaterialApp.router(
        title: 'SensorHub',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        routerConfig: _appRouter.config(),
      ),
    );
  }
}
