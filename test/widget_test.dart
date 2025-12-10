import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:tareafluttermvvm/main.dart';
import 'package:tareafluttermvvm/viewmodels/product_viewmodel.dart';

void main() {
  testWidgets('App should load ProductListScreen', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ProductViewModel(),
        child: const MyApp(),
      ),
    );

    expect(find.text('Productos - Fake Store API'), findsOneWidget);
  });
}
