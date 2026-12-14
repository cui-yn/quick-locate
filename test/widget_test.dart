import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quick_locate/main.dart' as app;

void main() {
  setUpAll(() async {
    // Ahem 把空格和数字也绘制成全宽方块。使用当前 Flutter SDK 的 Roboto 测量西文。
    final sdk = Platform.environment['FLUTTER_ROOT']!;
    final font = File('$sdk/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf');
    final loader = FontLoader('Roboto');
    loader.addFont(font.readAsBytes().then((bytes) => ByteData.sublistView(bytes)));
    await loader.load();
  });

  for (final width in [320, 360, 390]) {
    testWidgets('首页在 $width 宽度下保持左对齐和标题区间距', (WidgetTester tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width.toDouble(), 844);
      addTearDown(tester.view.reset);

      app.main();
      await tester.pumpAndSettle();

      final location = find.text('深圳罗湖 · 精度 4m');
      final mode = find.text('建筑模式 ⇄');
      final title = find.text('万象城 1号门');
      final landmark = find.text('星巴克门口');
      final reference = find.text('右手20米 7-11  ·  正对面 中国银行');
      final bar = tester.getRect(find.ancestor(of: mode, matching: find.byType(Row)).first);
      final group = tester.getRect(find.ancestor(of: title, matching: find.byType(Padding)).first);

      expect(bar.left, 24);
      expect(bar.right, width - 24);
      expect(group.top - bar.bottom, 20);
      expect(tester.getTopLeft(title).dy - group.top, 12);
      expect(tester.getTopLeft(landmark).dy - tester.getBottomLeft(title).dy, 2);
      expect(tester.getTopLeft(reference).dy - tester.getBottomLeft(landmark).dy, 12);
      expect(group.bottom - tester.getBottomLeft(reference).dy, 8);

      expect(tester.widget<Text>(location).style!.fontSize, 14);
      expect(tester.widget<Text>(reference).style!.fontSize, 16);
      for (final line in [title, landmark, reference]) {
        expect(tester.getTopLeft(line).dx, 24);
      }
      for (final line in [title, landmark]) {
        final style = tester.widget<Text>(line).style!;
        expect(style.fontSize, 32);
        expect(style.fontWeight, FontWeight.w900);
      }
    });
  }
}
