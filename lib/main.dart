import 'package:flutter/material.dart';

import 'my_app.dart';

void main(){

  /// widget flutter binding
  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  ///flutter native splash

//FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(MyApp());
}
