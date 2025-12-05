import 'package:flutter/material.dart';
import 'package:fx_components/fx_components.dart';
import 'package:sdui_core/sdui_core.dart';

/// Registers all FX Components widgets
/// 
/// This should be called after registerBaseComponents() to register
/// all common FX Components that are available across templates
void registerFxComponents() {
  // Register basic text component
  WidgetRegistry.register('fx_text', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return FxText(
      props['text'] as String? ?? '',
      size: (props['size'] as num?)?.toDouble(),
      weight: parseFontWeight(props['weight'] as String?),
      color: parseColor(props['color'] as String?),
      align: parseTextAlign(props['align'] as String?),
      maxLines: props['maxLines'] as int?,
    );
  });

  // Register button component
  WidgetRegistry.register('fx_button', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return FxButton(
      text: props['text'] as String? ?? '',
      onPressed: () {
        // Actions will be handled by ActionWrapper
      },
    );
  });

  // Register image component
  WidgetRegistry.register('fx_image', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return FxImage(
      url: props['url'] as String? ?? props['imageUrl'] as String? ?? '',
      width: (props['width'] as num?)?.toDouble(),
      height: (props['height'] as num?)?.toDouble(),
    );
  });

  // Register chip component
  WidgetRegistry.register('fx_chip', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return FxChip(
      labelText: props['labelText'] as String? ?? props['label'] as String? ?? '',
      backgroundColor: parseColor(props['backgroundColor'] as String?),
      onChipTap: () {
        // Actions will be handled by ActionWrapper
      },
    );
  });

  // Register action buttons
  WidgetRegistry.register('fx_action_buttons', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return FxActionButtons(
      cancelLabel: props['cancelLabel'] as String? ?? 'Cancel',
      approveLabel: props['approveLabel'] as String? ?? 'Approve',
      onCancel: () {
        // Actions will be handled by ActionWrapper
      },
      onApprove: () {
        // Actions will be handled by ActionWrapper
      },
    );
  });

  // Register text field component
  WidgetRegistry.register('fx_text_field', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return FxTextField(
      label: props['label'] as String?,
      hint: props['hint'] as String?,
      initialValue: props['initialValue'] as String?,
      keyboardType: _parseTextInputType(props['keyboardType'] as String?),
      isMandatory: props['isMandatory'] as bool? ?? false,
      isOptional: props['isOptional'] as bool? ?? false,
      readOnly: props['readOnly'] as bool? ?? false,
      maxCharacter: props['maxCharacter'] as int?,
      minLine: props['minLine'] as int?,
      maxLine: props['maxLine'] as int?,
      prefixIcon: parseIcon(props['prefixIcon'] as String?),
      suffixIcon: parseIcon(props['suffixIcon'] as String?),
      error: props['error'] as String?,
      onChanged: (value) {
        // Actions will be handled by ActionWrapper
      },
      onTap: () {
        // Actions will be handled by ActionWrapper
      },
    );
  });

  // Register dashboard components
  WidgetRegistry.register('news_article_card', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return NewsArticleCard(
      imageUrl: props['imageUrl'] as String? ?? '',
      title: props['title'] as String? ?? '',
      description: props['description'] as String? ?? '',
      date: props['date'] as String? ?? '',
      time: props['time'] as String? ?? '',
      onCardTap: () {
        // Actions will be handled by ActionWrapper
      },
    );
  });

  // Register portfolio summary card
  WidgetRegistry.register('portfolio_summery_card', (json) {
    final props = json['props'] as Map<String, dynamic>;
    return PortfolioSummeryCard(
      amount: props['amount'] as String? ?? '0',
      currencySymbol: props['currencySymbol'] as String? ?? '\$',
      summeryType: props['summeryType'] as String? ?? '',
      iconUrl: props['iconUrl'] as String?,
      percentageChange: props['percentageChange'] as String?,
      backgroundColor: parseColor(props['backgroundColor'] as String?),
      amountColor: parseColor(props['amountColor'] as String?),
      iconColor: parseColor(props['iconColor'] as String?),
      borderRadius: props['borderRadius'] != null
          ? BorderRadius.circular((props['borderRadius'] as num).toDouble())
          : null,
      padding: parseEdgeInsets(props['padding'] as Map<String, dynamic>?),
    );
  });

  // Register trading account card
  WidgetRegistry.register('trading_account_card', (json) {
    final props = json['props'] as Map<String, dynamic>;
    final accountTypes = (props['accountTypes'] as List?)?.cast<String>() ?? [];
    final detailsJson = (props['details'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    
    final details = detailsJson.map((detail) {
      return TradingDetail(
        label: detail['label'] as String? ?? '',
        value: detail['value'] as String? ?? '',
        valueColor: parseColor(detail['valueColor'] as String?),
      );
    }).toList();

    return TradingAccountCard(
      accountTypes: accountTypes,
      details: details,
      backgroundColor: parseColor(props['backgroundColor'] as String?),
      elevation: (props['elevation'] as num?)?.toDouble(),
      borderRadiusGeometry: props['borderRadius'] != null
          ? BorderRadius.circular((props['borderRadius'] as num).toDouble())
          : null,
      isDividerVisible: props['isDividerVisible'] as bool? ?? true,
      dividerColor: parseColor(props['dividerColor'] as String?),
      labelStyle: _parseTextStyle(props['labelStyle'] as Map<String, dynamic>?),
      valueStyle: _parseTextStyle(props['valueStyle'] as Map<String, dynamic>?),
      accountTypeTextStyle: _parseTextStyle(props['accountTypeTextStyle'] as Map<String, dynamic>?),
    );
  });

  // Register wallet card with balance
  WidgetRegistry.register('wallet_card_with_balance', (json) {
    final props = json['props'] as Map<String, dynamic>;
    final walletJson = props['wallet'] as Map<String, dynamic>? ?? {};
    
    final wallet = Wallet(
      currency: walletJson['currency'] as String? ?? 'USD',
      flag: walletJson['flag'] as String? ?? '🏦',
      balance: (walletJson['balance'] as num?)?.toDouble() ?? 0.0,
      id: walletJson['id'] as String? ?? '',
    );

    return WalletCardWithBalance(
      wallet: wallet,
      isSelected: props['isSelected'] as bool? ?? false,
      onTap: () {
        // Actions will be handled by ActionWrapper
      },
      backgroundColor: parseColor(props['backgroundColor'] as String?),
      selectedBackgroundColor: parseColor(props['selectedBackgroundColor'] as String?),
      borderColor: parseColor(props['borderColor'] as String?),
      selectedBorderColor: parseColor(props['selectedBorderColor'] as String?),
      borderRadius: (props['borderRadius'] as num?)?.toDouble(),
      contentPadding: parseEdgeInsets(props['contentPadding'] as Map<String, dynamic>?),
    );
  });
}

// Helper function to parse TextInputType
TextInputType? _parseTextInputType(String? type) {
  if (type == null) return null;
  switch (type.toLowerCase()) {
    case 'text':
      return TextInputType.text;
    case 'number':
      return TextInputType.number;
    case 'phone':
      return TextInputType.phone;
    case 'email':
      return TextInputType.emailAddress;
    case 'url':
      return TextInputType.url;
    case 'multiline':
      return TextInputType.multiline;
    default:
      return TextInputType.text;
  }
}

// Helper function to parse TextStyle from JSON
TextStyle? _parseTextStyle(Map<String, dynamic>? styleJson) {
  if (styleJson == null) return null;
  return TextStyle(
    fontSize: (styleJson['fontSize'] as num?)?.toDouble(),
    fontWeight: parseFontWeight(styleJson['fontWeight'] as String?),
    color: parseColor(styleJson['color'] as String?),
  );
}

