import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sdui_models/sdui_models.dart';
import '../../controllers/screen_builder_controller.dart';

/// Right panel for editing selected component properties
class PropertiesPanel extends StatelessWidget {
  const PropertiesPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ScreenBuilderController>(
      builder: (context, controller, _) {
        if (controller.selectedComponent == null) {
          return Container(
            color: Colors.grey[50],
            child: const Center(
              child: Text(
                'Select a component to edit properties',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          );
        }

        final component = controller.selectedComponent!;

        return Container(
          color: Colors.grey[50],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Properties: ${component.type}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _PropertyEditor(
                      label: 'ID',
                      value: component.id,
                      readOnly: true,
                    ),
                    const SizedBox(height: 16),
                    _PropertyEditor(
                      label: 'Type',
                      value: component.type,
                      readOnly: true,
                    ),
                    const SizedBox(height: 16),
                    ...component.props.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _PropertyEditor(
                          label: entry.key,
                          value: entry.value.toString(),
                          onChanged: (value) {
                            // Try to parse as appropriate type
                            dynamic parsedValue = value;
                            if (value == 'true' || value == 'false') {
                              parsedValue = value == 'true';
                            } else if (double.tryParse(value) != null) {
                              parsedValue = double.parse(value);
                            } else if (int.tryParse(value) != null) {
                              parsedValue = int.parse(value);
                            }

                            controller.updateComponentProperty(
                              component.id,
                              entry.key,
                              parsedValue,
                            );
                          },
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 16),
                    const Text(
                      'Actions',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (component.actions != null)
                      ...component.actions!.asMap().entries.map((entry) {
                        final action = entry.value;
                        return Card(
                          child: ListTile(
                            title: Text(
                              '${action.trigger}: ${action.action.type}',
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                controller.removeAction(
                                  component.id,
                                  entry.key,
                                );
                              },
                            ),
                          ),
                        );
                      }),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Add Action'),
                      onPressed: () =>
                          _showAddActionDialog(context, controller, component),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddActionDialog(
    BuildContext context,
    ScreenBuilderController controller,
    ComponentData component,
  ) {
    String selectedTrigger = 'onTap';
    String selectedActionType = 'navigate';
    final payloadController = TextEditingController(text: '{}');

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Action'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Trigger',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedTrigger,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'onTap', child: Text('onTap')),
                    DropdownMenuItem(value: 'onLongPress', child: Text('onLongPress')),
                    DropdownMenuItem(value: 'onSubmit', child: Text('onSubmit')),
                    DropdownMenuItem(value: 'onChanged', child: Text('onChanged')),
                    DropdownMenuItem(value: 'onCancel', child: Text('onCancel')),
                    DropdownMenuItem(value: 'onApprove', child: Text('onApprove')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedTrigger = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Action Type',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedActionType,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'navigate', child: Text('Navigate')),
                    DropdownMenuItem(value: 'openLink', child: Text('Open Link')),
                    DropdownMenuItem(value: 'submitForm', child: Text('Submit Form')),
                    DropdownMenuItem(value: 'showDialog', child: Text('Show Dialog')),
                    DropdownMenuItem(value: 'showSnackbar', child: Text('Show Snackbar')),
                    DropdownMenuItem(value: 'custom', child: Text('Custom')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedActionType = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Payload (JSON)',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: payloadController,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    hintText: _getPayloadHint(selectedActionType),
                    helperText: _getPayloadHelper(selectedActionType),
                  ),
                  maxLines: 4,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                try {
                  // Parse payload JSON
                  final payload = <String, dynamic>{};
                  final payloadText = payloadController.text.trim();
                  
                  if (payloadText.isNotEmpty && payloadText != '{}') {
                    try {
                      // Try to parse as JSON
                      final decoded = jsonDecode(payloadText);
                      if (decoded is Map) {
                        payload.addAll(Map<String, dynamic>.from(decoded));
                      } else {
                        // If not a map, create a simple payload
                        payload['value'] = decoded;
                      }
                    } catch (e) {
                      // If JSON parsing fails, treat as a simple string value
                      if (selectedActionType == 'navigate') {
                        payload['destination'] = payloadText;
                      } else {
                        payload['value'] = payloadText;
                      }
                    }
                  } else {
                    // Default payloads based on action type
                    if (selectedActionType == 'navigate') {
                      payload['destination'] = '/';
                    }
                  }

                  final action = ActionBinding(
                    trigger: selectedTrigger,
                    action: ActionData(
                      type: selectedActionType,
                      payload: payload,
                    ),
                  );

                  controller.addAction(component.id, action);
                  Navigator.of(context).pop();
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  String _getPayloadHint(String actionType) {
    switch (actionType) {
      case 'navigate':
        return '{"destination": "/home"}';
      case 'openLink':
        return '{"url": "https://example.com"}';
      case 'submitForm':
        return '{"formId": "myForm"}';
      case 'showDialog':
        return '{"title": "Dialog", "message": "Content"}';
      case 'showSnackbar':
        return '{"message": "Hello!"}';
      default:
        return '{"key": "value"}';
    }
  }

  String? _getPayloadHelper(String actionType) {
    switch (actionType) {
      case 'navigate':
        return 'Destination route path';
      case 'openLink':
        return 'URL to open';
      case 'submitForm':
        return 'Form identifier';
      case 'showDialog':
        return 'Dialog title and message';
      case 'showSnackbar':
        return 'Snackbar message';
      default:
        return 'Custom payload data';
    }
  }
}

class _PropertyEditor extends StatelessWidget {
  final String label;
  final String value;
  final bool readOnly;
  final ValueChanged<String>? onChanged;

  const _PropertyEditor({
    required this.label,
    required this.value,
    this.readOnly = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: TextEditingController(text: value),
          readOnly: readOnly,
          enabled: !readOnly,
          onChanged: onChanged,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            filled: readOnly,
            fillColor: readOnly ? Colors.grey[200] : null,
          ),
        ),
      ],
    );
  }
}
