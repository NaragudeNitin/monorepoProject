import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sdui_core/sdui_core.dart';
import 'package:sdui_models/sdui_models.dart';
import '../../controllers/screen_builder_controller.dart';

/// Center canvas area where components are displayed and can be reordered
class CanvasArea extends StatefulWidget {
  const CanvasArea({super.key});

  @override
  State<CanvasArea> createState() => _CanvasAreaState();
}

class _CanvasAreaState extends State<CanvasArea> {
  bool _showPreview = true; // Toggle between preview and list view

  @override
  Widget build(BuildContext context) {
    return Consumer<ScreenBuilderController>(
      builder: (context, controller, _) {
        if (controller.components.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.dashboard, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'Click components from the sidebar to add them',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // Toggle button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    _showPreview ? 'Preview Mode' : 'List Mode',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(width: 8),
                  Switch(
                    value: _showPreview,
                    onChanged: (value) {
                      setState(() {
                        _showPreview = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Content area
            Expanded(
              child: _showPreview
                  ? _PreviewView(controller: controller)
                  : _ListView(controller: controller),
            ),
          ],
        );
      },
    );
  }
}

/// Preview view showing actual rendered widgets
class _PreviewView extends StatelessWidget {
  final ScreenBuilderController controller;

  const _PreviewView({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.components.length,
        onReorder: (oldIndex, newIndex) {
          controller.reorderComponents(oldIndex, newIndex);
        },
        itemBuilder: (context, index) {
          final component = controller.components[index];
          final isSelected = controller.selectedComponent?.id == component.id;

          return _PreviewComponentCard(
            key: ValueKey(component.id),
            component: component,
            isSelected: isSelected,
            onTap: () => controller.selectComponent(component.id),
          );
        },
      ),
    );
  }
}

/// Preview component card with drag handle
class _PreviewComponentCard extends StatelessWidget {
  final ComponentData component;
  final bool isSelected;
  final VoidCallback onTap;

  const _PreviewComponentCard({
    required super.key,
    required this.component,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Container(
            color: Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drag handle
                // Container(
                //   padding: const EdgeInsets.symmetric(
                //     vertical: 8,
                //     horizontal: 4,
                //   ),
                //   child: const Icon(
                //     Icons.drag_handle,
                //     color: Colors.grey,
                //     size: 20,
                //   ),
                // ),
                // Component preview
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: _buildComponentPreview(component),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComponentPreview(ComponentData component) {
    try {
      return WidgetRegistry.buildFromComponentData(component);
    } catch (e) {
      return Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.error, color: Colors.red),
            const SizedBox(height: 8),
            Text(
              'Preview Error: ${component.type}',
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
            Text(
              e.toString(),
              style: const TextStyle(color: Colors.grey, fontSize: 10),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
    }
  }
}

/// List view showing component cards
class _ListView extends StatelessWidget {
  final ScreenBuilderController controller;

  const _ListView({required this.controller});

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.components.length,
      onReorder: (oldIndex, newIndex) {
        controller.reorderComponents(oldIndex, newIndex);
      },
      itemBuilder: (context, index) {
        final component = controller.components[index];
        final isSelected = controller.selectedComponent?.id == component.id;

        return _ComponentCard(
          key: ValueKey(component.id),
          component: component,
          isSelected: isSelected,
          onTap: () => controller.selectComponent(component.id),
          onDelete: () => controller.removeComponent(component.id),
        );
      },
    );
  }
}

class _ComponentCard extends StatelessWidget {
  final ComponentData component;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _ComponentCard({
    required super.key,
    required this.component,
    required this.isSelected,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isSelected ? 4 : 1,
      color: isSelected ? Colors.blue[50] : Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              const Icon(Icons.drag_handle, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      component.type,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    if (component.props.isNotEmpty)
                      Text(
                        '${component.props.length} properties',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
                tooltip: 'Delete component',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
