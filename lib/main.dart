import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared/model/TemaProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => Temaprovider(),
      child: MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Temaprovider>(
      builder: (context, value, child) {
        return MaterialApp(
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.TemaMode,
          debugShowCheckedModeBanner: false,
          home: HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final temaProvider = Provider.of<Temaprovider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(
        "Ganti Mode"
        )
        ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Mode Gelap'),
            Switch(
              value: temaProvider.ModeGelap,
              onChanged: (value) {
                temaProvider.gantitema(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
