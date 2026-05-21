import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'camera_screen.dart';
import 'import_screen.dart';
import 'media_type.dart';
import 'result_screen.dart';
import 'test_effect_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '苦瓜脸相机',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFD2E3C6), // 浅绿
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD2E3C6), // 浅绿
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF5F5DC), // 米黄
            foregroundColor: Colors.black,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: const Color(0xFFF5F5DC), // 米黄
            foregroundColor: Colors.black,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8DAB7F),
          primary: const Color(0xFF8DAB7F),
        ),
      ),
      routes: {
        '/camera': (_) => const CameraScreen(),
        '/import': (_) => const ImportScreen(),
        '/test_effect': (_) => const TestEffectScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/result') {
          final args = settings.arguments as ResultRouteArgs;
          return MaterialPageRoute(
            builder: (_) => ResultScreen(mediaType: args.mediaType, outputPath: args.outputPath),
          );
        }
        return null;
      },
      home: const HomePage(),
    );
  }
}

// 首页 - 有两个按钮
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF8DAB7F), // 牛油果绿
      appBar: AppBar(
        title: const Text('苦瓜脸相机'),
        backgroundColor: const Color(0xFF8DAB7F), // 牛油果绿
        elevation: 0,
      ),
      body: Stack(
        children: [
          const _BitterGourdBackground(), // 随机分布的可爱苦瓜背景
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 第一个按钮：开始拍摄
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CameraScreen()), // 改为 CameraScreen
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 60),
                  ),
                  child: const Text(
                    '开始拍摄',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // 第二个按钮：从相册导入
                ElevatedButton(
                  onPressed: () async {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ImportScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(200, 60),
                  ),
                  child: const Text(
                    '从相册导入',
                    style: TextStyle(fontSize: 18),
                  ),
                ),

                // Debug mode: test effect on bundled images
                if (kDebugMode) ...[
                  const SizedBox(height: 30),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/test_effect');
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(200, 60),
                    ),
                    child: const Text(
                      '测试特效（调试）',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BitterGourdBackground extends StatelessWidget {
  const _BitterGourdBackground();

  @override
  Widget build(BuildContext context) {
    // 使用固定的随机种子，保证每次页面重绘时苦瓜旋转角度不跳动
    final random = Random(42);
    
    // 使用 GridView 或 Column+Row 均匀分布
    // 为了实现背景效果，这里使用嵌套的列和行，均匀填满屏幕
    return LayoutBuilder(
      builder: (context, constraints) {
        // 计算行数和列数，使苦瓜均匀分布
        const double itemWidth = 100.0;
        const double itemHeight = 120.0;
        final int columns = (constraints.maxWidth / itemWidth).ceil() + 1;
        final int rows = (constraints.maxHeight / itemHeight).ceil() + 1;

        return Stack(
          children: [
            for (int r = 0; r < rows; r++)
              for (int c = 0; c < columns; c++)
                Positioned(
                  left: c * itemWidth - (itemWidth / 2) + (r % 2 == 0 ? 0 : 20), // 奇偶行稍微错开
                  top: r * itemHeight - (itemHeight / 2),
                  child: Transform.rotate(
                    // 给每个位置一个固定的旋转角度，看起来更自然
                    angle: -0.5 + random.nextDouble(),
                    child: const Opacity(
                      opacity: 0.5,
                      child: _CuteBitterGourd(),
                    ),
                  ),
                ),
          ],
        );
      },
    );
  }
}

class _CuteBitterGourd extends StatelessWidget {
  const _CuteBitterGourd();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 苦瓜身体 (深一点的绿色椭圆，表面带点粗糙感，这里用多个小圆叠在一起模拟)
          Positioned(
            bottom: 10,
            child: Container(
              width: 50,
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFF6B8E23), // 稍微深一点的绿
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
            ),
          ),
          // 苦瓜表面的疙瘩 (用几个小浅绿色圆圈装饰)
          Positioned(
            top: 25,
            left: 20,
            child: _buildBump(),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: _buildBump(),
          ),
          Positioned(
            bottom: 25,
            left: 25,
            child: _buildBump(),
          ),
          // 苦瓜的藤蔓 (顶部的一条线)
          Positioned(
            top: 5,
            child: Container(
              width: 6,
              height: 15,
              decoration: BoxDecoration(
                color: const Color(0xFF556B2F),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          // 可爱的表情 ( > x < )
          const Positioned(
            bottom: 35,
            child: Text(
              '> x <',
              style: TextStyle(
                color: Color(0xFFF5F5DC), // 米黄色表情
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // 小腮红
          Positioned(
            bottom: 35,
            left: 15,
            child: Container(
              width: 8,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.pink.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: 35,
            right: 15,
            child: Container(
              width: 8,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.pink.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBump() {
    return Container(
      width: 8,
      height: 12,
      decoration: BoxDecoration(
        color: const Color(0xFF8DAB7F).withOpacity(0.8),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}