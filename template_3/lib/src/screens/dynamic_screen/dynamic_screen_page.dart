import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sdui_core/sdui_core.dart';
import 'package:sdui_models/sdui_models.dart';
import 'package:service_layer/service_layer.dart';
import '../../sdui/template_action_handler.dart';

/// Page that renders a dynamic screen from SDUI configuration
class DynamicScreenPage extends StatefulWidget {
  final String screenId;
  final String? tenantId;

  const DynamicScreenPage({
    super.key,
    required this.screenId,
    this.tenantId,
  });

  @override
  State<DynamicScreenPage> createState() => _DynamicScreenPageState();
}

class _DynamicScreenPageState extends State<DynamicScreenPage> {
  ScreenConfig? _screenConfig;
  bool _isLoading = true;
  String? _error;

  // Demo JSON data for testing (fallback when API fails)
  static const String _demoJsonData = '''
{
  "screenId": "new_screen",
  "tenantId": "asdhfiuqw328qe",
  "components": [
    {
      "id": "comp_1763725545833",
      "type": "fx_action_buttons",
      "props": {}
    },
    {
      "id": "comp_1763725561515",
      "type": "fx_chip",
      "props": {}
    },
    {
      "id": "comp_1763725554615",
      "type": "news_article_card",
      "props": {}
    }
  ],
  "metadata": {
    "title": "new_screen",
    "description": "Screen created via Admin Web CRM"
  },
  "version": "1.0",
  "createdAt": "2025-11-21T17:16:25.865",
  "updatedAt": "2025-11-21T17:16:25.865"
}
''';

  @override
  void initState() {
    super.initState();
    _loadScreenConfig();
  }

  Future<void> _loadScreenConfig() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Initialize HttpEngine if not already initialized
      // This should ideally be done at app startup, but we do it here as fallback
      // Use localhost for local development
      final repository = ScreenRepository(
        baseUrl: 'http://localhost:3000/api/brand',
      );
      final config = await repository.fetchScreenConfig(
        screenId: widget.screenId,
        tenantId: widget.tenantId,
      );

      if (mounted) {
        setState(() {
          _screenConfig = config;
          _isLoading = false;
        });
      }
    } catch (e) {
      // Fallback to demo JSON data when API fails
      // TODO: Remove this demo fallback when API is ready
      if (mounted) {
        try {
          final demoJson = jsonDecode(_demoJsonData) as Map<String, dynamic>;
          final demoConfig = ScreenConfig.fromJson(demoJson);
          setState(() {
            _screenConfig = demoConfig;
            _isLoading = false;
            _error = null; // Clear error since we're using demo data
          });
          debugPrint('Using demo JSON data (API call failed: $e)');
        } catch (parseError) {
          // If demo JSON also fails, show error
          setState(() {
            _error = 'API Error: $e\nDemo JSON Parse Error: $parseError';
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_error != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Failed to load screen',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loadScreenConfig,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_screenConfig == null) {
      return const Scaffold(
        body: Center(
          child: Text('Screen configuration not found'),
        ),
      );
    }

    // Get router from context
    final router = GoRouter.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
            _screenConfig!.metadata?['title'] as String? ?? 'Dynamic Screen'),
      ),
      body: DynamicScreenRenderer(
        screenConfig: _screenConfig!,
        actionHandler: TemplateActionHandler(router: router),
      ),
    );
  }
}
