import 'package:kitchen_operation/viewmodels/kitchen_operation_viewmodel.dart';
import 'package:kitchen_operation/provider/theme_provider.dart';
import 'package:provider/provider.dart';

final providers = [
  ChangeNotifierProvider(create: (_) => ThemeProvider()),
  ChangeNotifierProvider(create: (_) => KitchenOperationViewModel()),
];
