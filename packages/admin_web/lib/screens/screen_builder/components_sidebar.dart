import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/screen_builder_controller.dart';

/// Left sidebar showing available components to add
class ComponentsSidebar extends StatelessWidget {
  const ComponentsSidebar({super.key});

  /// Like this if we select map the components of the respective types then we can make it more dynamic

  final List<Map<String, String>> _availableComponents = const [
    // Layout Components
    {'type': 'column', 'name': 'Column', 'icon': 'view_column', 'category': 'Layout'},
    {'type': 'row', 'name': 'Row', 'icon': 'view_agenda', 'category': 'Layout'},
    {'type': 'padding', 'name': 'Padding', 'icon': 'padding', 'category': 'Layout'},
    {'type': 'fx_container', 'name': 'Container', 'icon': 'crop_free', 'category': 'Layout'},
    
    // Basic Components
    {'type': 'fx_text', 'name': 'Text', 'icon': 'text_fields', 'category': 'Basic'},
    {'type': 'fx_button', 'name': 'Button', 'icon': 'smart_button', 'category': 'Basic'},
    {'type': 'fx_image', 'name': 'Image', 'icon': 'image', 'category': 'Basic'},
    {'type': 'fx_chip', 'name': 'Chip', 'icon': 'label', 'category': 'Basic'},
    {'type': 'fx_action_buttons', 'name': 'Action Buttons', 'icon': 'double_arrow', 'category': 'Basic'},
    {'type': 'fx_text_field', 'name': 'Text Field', 'icon': 'text_fields', 'category': 'Basic'},
    
    // Dashboard Components
    {'type': 'news_article_card', 'name': 'News Card', 'icon': 'article', 'category': 'Dashboard'},
    {'type': 'portfolio_summery_card', 'name': 'Portfolio Summary', 'icon': 'account_balance', 'category': 'Dashboard'},
    {'type': 'trading_account_card', 'name': 'Trading Account', 'icon': 'trending_up', 'category': 'Dashboard'},
    {'type': 'wallet_card_with_balance', 'name': 'Wallet Card', 'icon': 'account_balance_wallet', 'category': 'Dashboard'},
  ];

  @override
  Widget build(BuildContext context) {
    // Group components by category
    final groupedComponents = <String, List<Map<String, String>>>{};
    for (final component in _availableComponents) {
      final category = component['category'] ?? 'Other';
      groupedComponents.putIfAbsent(category, () => []).add(component);
    }

    return Container(
      color: Colors.grey[100],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Components',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: groupedComponents.length,
              itemBuilder: (context, categoryIndex) {
                final category = groupedComponents.keys.elementAt(categoryIndex);
                final components = groupedComponents[category]!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                    ...components.map((component) => _ComponentItem(
                          type: component['type']!,
                          name: component['name']!,
                          icon: component['icon']!,
                        )),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ComponentItem extends StatelessWidget {
  final String type;
  final String name;
  final String icon;

  const _ComponentItem({
    required this.type,
    required this.name,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(_getIconData(icon)),
      title: Text(name),
      subtitle: Text(type, style: const TextStyle(fontSize: 12)),
      onTap: () {
        final controller = Provider.of<ScreenBuilderController>(
          context,
          listen: false,
        );
        controller.addComponent(type);
      },
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'text_fields':
        return Icons.text_fields;
      case 'smart_button':
        return Icons.smart_button;
      case 'image':
        return Icons.image;
      case 'label':
        return Icons.label;
      case 'double_arrow':
        return Icons.double_arrow;
      case 'crop_free':
        return Icons.crop_free;
      case 'view_column':
        return Icons.view_column;
      case 'view_agenda':
        return Icons.view_agenda;
      case 'padding':
        return Icons.padding;
      case 'article':
        return Icons.article;
      case 'account_balance':
        return Icons.account_balance;
      case 'trending_up':
        return Icons.trending_up;
      case 'account_balance_wallet':
        return Icons.account_balance_wallet;
      default:
        return Icons.widgets;
    }
  }
}

