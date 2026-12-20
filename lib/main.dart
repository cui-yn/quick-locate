import 'package:flutter/material.dart';
import 'package:flutter_code_locator/flutter_code_locator.dart';

void main() {
  runApp(const CodeLocator(child: MaterialApp(home: QuickLocateApp())));
}

class QuickLocateApp extends StatelessWidget {
  const QuickLocateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Row(children: [
                Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                      color: const Color(0xFF10B981), shape: BoxShape.circle),
                ),
                const SizedBox(
                  width: 6,
                ),
                Text(
                  "深圳罗湖 · 精度 4m",
                  style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
              ]),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                    color: Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(999)),
                child: Text(
                  '建筑模式 ⇄',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF475569),
                  ),
                ),
              )
            ]),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.fromLTRB(0, 12, 0, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('万象城 1号门',
                      style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 32,
                          fontWeight: FontWeight.w900)),
                  SizedBox(height: 2),
                  Text(
                    '星巴克门口',
                    style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 32,
                        fontWeight: FontWeight.w900),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Text('右手20米 7-11  ·  正对面 中国银行',
                      style: TextStyle(
                          color: Color(0xFF475569),
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
