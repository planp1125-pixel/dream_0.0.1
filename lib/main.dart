import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const SettaiAIApp());
}

class SettaiAIApp extends StatelessWidget {
  const SettaiAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Settai AI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const platform = MethodChannel('com.aicompanion.settaiai/overlay');
  bool _isOverlayShowing = false;
  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    try {
      final bool result = await platform.invokeMethod('canDrawOverlays');
      setState(() {
        _hasPermission = result;
      });
    } catch (e) {
      debugPrint('Error checking permission: $e');
    }
  }

  Future<void> _requestPermission() async {
    try {
      await platform.invokeMethod('requestOverlayPermission');
      // Wait a bit for user to grant permission
      await Future.delayed(const Duration(seconds: 2));
      await _checkPermission();
    } catch (e) {
      debugPrint('Error requesting permission: $e');
    }
  }

  Future<void> _toggleOverlay() async {
    if (!_hasPermission) {
      _showSnackBar('Please grant overlay permission first');
      return;
    }

    try {
      if (_isOverlayShowing) {
        await platform.invokeMethod('hideOverlay');
        setState(() {
          _isOverlayShowing = false;
        });
        _showSnackBar('Overlay hidden');
      } else {
        await platform.invokeMethod('showOverlay');
        setState(() {
          _isOverlayShowing = true;
        });
        _showSnackBar('Overlay showing! You can drag it around.');
      }
    } catch (e) {
      debugPrint('Error toggling overlay: $e');
      _showSnackBar('Error: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Settai AI Companion'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.bubble_chart,
                size: 100,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 32),
              Text(
                'Floating AI Companion',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text(
                _isOverlayShowing
                    ? 'Overlay is currently showing'
                    : 'Overlay is hidden',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                _hasPermission
                    ? '✓ Permission granted'
                    : '✗ Permission needed',
                style: TextStyle(
                  color: _hasPermission ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 48),
              if (!_hasPermission)
                ElevatedButton.icon(
                  onPressed: _requestPermission,
                  icon: const Icon(Icons.lock_open),
                  label: const Text('Grant Overlay Permission'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                ),
              if (_hasPermission) ...[
                ElevatedButton.icon(
                  onPressed: _toggleOverlay,
                  icon: Icon(_isOverlayShowing ? Icons.visibility_off : Icons.visibility),
                  label: Text(_isOverlayShowing ? 'Hide Overlay' : 'Show Overlay'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: _checkPermission,
                  child: const Text('Refresh Permission Status'),
                ),
              ],
              const SizedBox(height: 48),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'About',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'This is a basic overlay demo. The orange circle can be dragged around your screen and will stay on top of other apps.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
