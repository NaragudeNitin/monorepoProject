import 'package:flutter/material.dart';
import 'package:fx_components/core/themes/app_text_theme.dart';

/// A customizable card widget that represents an account plan.
/// It displays the plan name, minimum deposit, features, and an add account button.
/// Additionally, it can show a "Recommended" label in the top-right corner.
///
/// The widget allows for dynamic content, making it easy to use in various contexts.
///
/// Example usage:
/// ```dart
/// AccountPlanCard(
///   planName: 'Basic Plan',
///   minimumDeposit: 100.0,
///   features: ['Feature 1', 'Feature 2', 'Feature 3'],
///   addAccountButton: ElevatedButton(onPressed: () {}, child: Text('Add Account')),
/// );
/// ```
class AccountPlanCard extends StatelessWidget {
  /// The name of the account plan, e.g., "Basic Plan".
  final String planName;

  /// The minimum deposit required for this account plan.
  final double minimumDeposit;

  /// A list of features available in this account plan.
  final List<String> features;

  /// A custom widget (typically a button) for adding an account associated with this plan.
  final Widget addAccountButton;

  /// Optional property to show a "Recommended" label in the top-right corner.
  /// Set to `true` if the card should be marked as recommended, `false` otherwise.
  final bool isRecommended;

  /// Constructor for the AccountPlanCard.
  const AccountPlanCard({
    super.key,
    required this.planName,
    required this.minimumDeposit,
    required this.features,
    required this.addAccountButton,
    this.isRecommended = false, // Default value is false
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Card Container
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Plan Name
              Text(
                planName,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),

              // Minimum Deposit
              Row(
                children: [
                  Text(
                    minimumDeposit.toStringAsFixed(
                      1,
                    ), // Display with 1 decimal place
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'minimum deposit',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Add Account Button (Dynamic)
              addAccountButton,

              const SizedBox(height: 20),

              // Features List (Dynamically generated from the features list)
              ...features.asMap().entries.map((entry) {
                int index = entry.key; // Index of the feature
                String feature = entry.value; // Feature text
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        children: [
                          // Checkmark Icon
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.teal[400],
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Feature Text
                          Text(
                            feature,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Add Divider only if this is not the last feature
                    if (index != features.length - 1)
                      Divider(
                        color:
                            Colors.grey[300], // Optional color for the divider
                        thickness: 1, // Divider thickness
                      ),
                  ],
                );
              }).toList(),
            ],
          ),
        ),

        // Recommended Label (Conditional rendering based on isRecommended)
        if (isRecommended)
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.teal.shade500,
              ),
              child: Text(
                'Recommended',
                style: AppTextTheme.fallback().textXs.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
