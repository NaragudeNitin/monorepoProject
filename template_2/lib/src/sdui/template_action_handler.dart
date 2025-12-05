import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sdui_core/sdui_core.dart';
import 'package:sdui_models/sdui_models.dart';
import 'package:url_launcher/url_launcher.dart';

/// Template-specific action handler for template_2
///
/// Delegates to existing routing system and business logic
class TemplateActionHandler extends ActionHandler {
  final GoRouter router;

  TemplateActionHandler({
    required this.router,
  });

  @override
  Future<void> handleAction(BuildContext context, ActionData action) async {
    try {
      switch (action.type) {
        case 'navigate':
          await _handleNavigate(context, action.payload);
          break;
        case 'openLink':
          await _handleOpenLink(context, action.payload);
          break;
        case 'submitForm':
          await _handleSubmitForm(context, action.payload);
          break;
        case 'showDialog':
          await _handleShowDialog(context, action.payload);
          break;
        case 'showSnackBar':
          _handleShowSnackBar(context, action.payload);
          break;
        case 'goBack':
          _handleGoBack(context);
          break;
        default:
          debugPrint('Unknown action type: ${action.type}');
          // Handle custom actions if needed
          await _handleCustomAction(context, action);
      }
    } catch (e, stackTrace) {
      debugPrint('Error handling action ${action.type}: $e');
      debugPrint('Stack trace: $stackTrace');
      // Show error to user
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _handleNavigate(
    BuildContext context,
    Map<String, dynamic> payload,
  ) async {
    final destination = payload['destination'] as String?;
    if (destination == null) {
      debugPrint('Navigate action missing destination');
      return;
    }

    // Use existing GoRouter navigation
    if (context.mounted) {
      router.go(destination);
    }
  }

  Future<void> _handleOpenLink(
    BuildContext context,
    Map<String, dynamic> payload,
  ) async {
    final url = payload['url'] as String?;
    if (url == null) {
      debugPrint('OpenLink action missing URL');
      return;
    }

    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open URL')),
        );
      }
    }
  }

  Future<void> _handleSubmitForm(
    BuildContext context,
    Map<String, dynamic> payload,
  ) async {
    // Delegate to existing form handling logic
    final formData = payload['data'];
    final endpoint = payload['endpoint'] as String?;

    if (endpoint == null) {
      debugPrint('SubmitForm action missing endpoint');
      return;
    }

    // TODO: Integrate with existing form submission logic
    // This should use the network_layer or service_layer
    debugPrint('Submitting form to $endpoint with data: $formData');
  }

  Future<void> _handleShowDialog(
    BuildContext context,
    Map<String, dynamic> payload,
  ) async {
    final title = payload['title'] as String?;
    final message = payload['message'] as String?;
    final actions = payload['actions'] as List?;

    if (context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: title != null ? Text(title) : null,
          content: message != null ? Text(message) : null,
          actions: actions != null
              ? (actions as List).map((action) {
                  return TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Handle action if needed
                    },
                    child: Text(action['label'] as String? ?? 'OK'),
                  );
                }).toList()
              : [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('OK'),
                  ),
                ],
        ),
      );
    }
  }

  void _handleShowSnackBar(
    BuildContext context,
    Map<String, dynamic> payload,
  ) {
    final message = payload['message'] as String?;
    if (message == null) return;

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: Duration(
            seconds: (payload['duration'] as num?)?.toInt() ?? 3,
          ),
        ),
      );
    }
  }

  void _handleGoBack(BuildContext context) {
    if (context.mounted && Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else if (context.mounted) {
      router.go('/home');
    }
  }

  Future<void> _handleCustomAction(
    BuildContext context,
    ActionData action,
  ) async {
    // Override this method in subclasses to handle custom actions
    debugPrint('Custom action not handled: ${action.type}');
  }
}

