import 'package:material_ui/material_ui.dart';
import 'package:project2/Appbar/Appbar.dart';
import 'package:project2/bottomnavigation/bottomnavigation.dart';
import 'package:project2/grid/grid.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Scaffold(body: Bottomnavigation()),
    );
  }
}
