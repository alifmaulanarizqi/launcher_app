import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class KotlinAppScreen extends StatelessWidget {
  const KotlinAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      return _AndroidKotlinView();
    } else if (Platform.isIOS) {
      return _IOSPlaceholder();
    }
    return const _UnsupportedPlatform();
  }
}

// Android: embed native Kotlin view via PlatformView
class _AndroidKotlinView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AndroidView(
      viewType: 'kotlin-app-view',
      layoutDirection: TextDirection.ltr,
      creationParams: const <String, dynamic>{},
      creationParamsCodec: const StandardMessageCodec(),
      onPlatformViewCreated: (_) {},
    );
  }
}

// iOS: tampilkan info karena Kotlin tidak tersedia di iOS
class _IOSPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B6B).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.android,
                  size: 52,
                  color: Color(0xFFFF6B6B),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Kotlin App',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Native Android · Kotlin',
                style: TextStyle(color: Color(0xFF5A5A7A), fontSize: 14),
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFFF6B6B).withOpacity(0.2),
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.info_outline, color: Color(0xFFFF6B6B), size: 28),
                    SizedBox(height: 12),
                    Text(
                      'Kotlin hanya tersedia di Android',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Di iOS, gunakan SwiftUI equivalent untuk menampilkan konten yang sama.',
                      style: TextStyle(color: Color(0xFF5A5A7A), fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UnsupportedPlatform extends StatelessWidget {
  const _UnsupportedPlatform();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0A0A1A),
      body: Center(
        child: Text(
          'Platform tidak didukung',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
