import 'package:flutter/material.dart';
import 'package:flutter_code_locator/flutter_code_locator.dart';

void main() {
  runApp(const CodeLocator(child: MaterialApp(home: QuickLocateApp())));
}

enum LocationMode {
  building('建筑模式 ⇄'),
  direction('方位模式 ⇄');

  const LocationMode(this.label);

  final String label;

  bool get isBuilding => this == building;

  bool get isDirection => this == direction;
}

class LocationDisplay {
  final String primaryAnchor;
  final String subAnchor;
  final String referenceText;

  const LocationDisplay(this.primaryAnchor, this.subAnchor, this.referenceText);
}

class QuickLocateApp extends StatefulWidget {
  const QuickLocateApp({super.key});

  @override
  State<QuickLocateApp> createState() => _QuickLocateAppState();
}

class _QuickLocateAppState extends State<QuickLocateApp> {
  LocationMode _locationMode = LocationMode.building;

  LocationDisplay get _locationDisplay => _locationMode.isBuilding
      ? const LocationDisplay('万象城 1号门', '星巴克门口', '右手20米 7-11  ·  正对面 中国银行')
      : const LocationDisplay('望京街 × 阜通东大街', '东北角 · 北 35米', '路北侧 · 面朝正北');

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
              GestureDetector(
                onTap: () {
                  setState(() {
                    _locationMode = _locationMode.isBuilding
                        ? LocationMode.direction
                        : LocationMode.building;
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                      color: Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(999)),
                  child: Text(
                    _locationMode.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF475569),
                    ),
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
                  Text(_locationDisplay.primaryAnchor,
                      style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 32,
                          fontWeight: FontWeight.w900)),
                  SizedBox(height: 2),
                  Text(
                    _locationDisplay.subAnchor,
                    style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 32,
                        fontWeight: FontWeight.w900),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Text(_locationDisplay.referenceText,
                      style: TextStyle(
                          color: Color(0xFF475569),
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                    child: FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text('分享位置')));
                  },
                  style: FilledButton.styleFrom(
                      backgroundColor: Color(0xFF0F172A),
                      minimumSize: const Size.fromHeight(56)),
                  child: Text(
                    '分享位置',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                )),
                SizedBox(
                  width: 10,
                ),
                FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text('SOS')));
                    },
                    style: FilledButton.styleFrom(
                        backgroundColor: Color(0xFFFEE2E2),
                        minimumSize: Size.zero,
                        fixedSize: const Size(56, 56),
                        padding: EdgeInsets.zero,
                        shape: const CircleBorder()),
                    child: Text(
                      'SOS',
                      style: TextStyle(
                          color: Color(0xFFDC2626),
                          fontSize: 14,
                          fontWeight: FontWeight.w900),
                    ))
              ],
            )
          ],
        ),
      )),
    );
  }
}
