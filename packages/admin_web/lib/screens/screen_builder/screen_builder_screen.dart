import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/screen_builder_controller.dart';
import 'components_sidebar.dart';
import 'canvas_area.dart';
import 'properties_panel.dart';

/// Main screen builder screen with sidebar, canvas, and properties panel
class ScreenBuilderScreen extends StatelessWidget {
  final String? screenId;
  final String? tenantId;

  const ScreenBuilderScreen({super.key, this.screenId, this.tenantId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          ScreenBuilderController()
            ..loadScreen(screenId ?? 'new_screen', tenantId).catchError((e) {
              // Screen doesn't exist yet, start with empty canvas
            }),
      child: const _ScreenBuilderContent(),
    );
  }
}

class _ScreenBuilderContent extends StatelessWidget {
  const _ScreenBuilderContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SDUI Screen Builder'),
        actions: [
          Consumer<ScreenBuilderController>(
            builder: (context, controller, _) {
              return IconButton(
                icon: const Icon(Icons.save),
                onPressed: () => _showSaveDialog(context, controller),
                tooltip: 'Save Screen',
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Toolbar with Save button (more visible)
          Consumer<ScreenBuilderController>(
            builder: (context, controller, _) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
                ),
                child: Row(
                  children: [
                    const Text(
                      'Screen Builder',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    if (controller.components.isNotEmpty)
                      Text(
                        '${controller.components.length} components',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.save, size: 18),
                      label: const Text('Save Screen'),
                      onPressed: () => _showSaveDialog(context, controller),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Main content area
          Expanded(
            child: Row(
              children: [
                // Left sidebar - Components
                const SizedBox(width: 250, child: ComponentsSidebar()),
                const VerticalDivider(width: 1),
                // Center - Canvas
                const Expanded(flex: 2, child: CanvasArea()),
                const VerticalDivider(width: 1),
                // Right - Properties Panel
                const SizedBox(width: 300, child: PropertiesPanel()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSaveDialog(
    BuildContext context,
    ScreenBuilderController controller,
  ) {
    final screenIdController = TextEditingController(
      text: controller.screenId ?? '',
    );
    final tenantIdController = TextEditingController(
      text: controller.tenantId ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Save Screen'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: screenIdController,
              decoration: const InputDecoration(
                labelText: 'Screen ID',
                hintText: 'e.g., home_v1',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: tenantIdController,
              decoration: const InputDecoration(
                labelText: 'Tenant ID',
                hintText: 'e.g., tenant_123',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final screenId = screenIdController.text.trim();
              final tenantId = tenantIdController.text.trim();

              if (screenId.isEmpty || tenantId.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Screen ID and Tenant ID are required'),
                  ),
                );
                return;
              }

              try {
                await controller.saveScreen(screenId, tenantId);
                if (context.mounted) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Screen saved successfully')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error saving screen: $e')),
                  );
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
