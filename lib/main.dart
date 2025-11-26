import 'package:flutter/material.dart';
import 'package:tugasmobile8/models/theme_provider.dart';
import 'package:tugasmobile8/screens/theme_setting.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, value, child) => MaterialApp(
          title: 'Theme Demo',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.themeMode,
          debugShowCheckedModeBanner: false,
          home: ThemeSetting(),
        ),
      ),
    ),
  );
}