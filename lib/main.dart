import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'formadepago_widget.dart';
import 'backend/backend.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakany Payment Demo',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
      theme: ThemeData(primarySwatch: Colors.blue),
      home: WebViewXPage(
        child: FormadepagoWidget(
          propertyref: PropertiesRecord(),
          tripref: TripsRecord(),
          notification: NotificationsRecord(),
        ),
      ),
    );
  }
}
