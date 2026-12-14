import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MixxFit',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: Scaffold(
        appBar: AppBar(
          title: Text("MixxFit Begins!"),
          centerTitle: true,
          backgroundColor: Colors.amber,
        ),
      ),
    );
  }
}
