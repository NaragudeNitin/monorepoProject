// GENERATED CODE - DO NOT MODIFY BY HAND
// *************************************************************
// Widgetbook catalog for the fx_components design system.
// Regenerate with `dart run scripts/generate_widgetbook.dart`.
// *************************************************************

/*
================================================================================
Widgetbook Catalog
================================================================================
This entry point bootstraps Widgetbook for the fx_components design system.

Quickstart
----------
1. Run `dart run scripts/generate_widgetbook.dart` whenever widgets change.
2. Launch Widgetbook locally with:
       flutter run lib/widgetbook.dart
3. Explore themes, devices, and knobs to validate components interactively.

Adding New Widgets
------------------
- Create your widget in `lib/fx_components/` (or a scanned directory).
- Ensure it extends `StatelessWidget` or `StatefulWidget`.
- Rerun the generation script to add it to Widgetbook automatically.

Code Generation & Cloud
-----------------------
- Optional: add annotated use cases in `lib/widgetbook_usecases/` and run:
       flutter pub run build_runner build --delete-conflicting-outputs
- Optional: configure Widgetbook Cloud via `widgetbook.yaml`, then:
       dart pub global activate widgetbook_cli
       widgetbook build
       widgetbook upload
*/

import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'core/themes/theme_handler.dart';
import 'features/dashboard/widgets/news_artical_card.dart';
import 'features/dashboard/widgets/portfolio_summery_card.dart';
import 'features/dashboard/widgets/trading_account_card.dart';
import 'features/dashboard/widgets/wallet_card_with_balance.dart';
import 'features/notifications/fx_notification_type_icon.dart';
import 'features/notifications/notification_tile.dart';
import 'features/support_center/support_card.dart';
import 'features/trading_account/account_plan_card.dart';
import 'fx_components/custom_button.dart';
import 'fx_components/fx_action_buttons.dart';
import 'fx_components/fx_chip.dart';
import 'fx_components/fx_image.dart';
import 'fx_components/fx_multiselect_dropdown_widget.dart';
import 'fx_components/fx_text_field.dart';
import 'fx_components/manage_accounts/fx_account_type_card.dart';
import 'fx_components/manage_accounts/fx_add_action_text.dart';
import 'fx_components/manage_accounts/fx_button.dart';
import 'fx_components/manage_accounts/fx_overview.dart';
import 'fx_components/manage_accounts/fx_range_slider.dart';
import 'fx_components/manage_accounts/fx_strategy_card.dart';
import 'fx_components/manage_accounts/fx_strategy_info.dart';
import 'fx_components/manage_accounts/fx_toggle.dart';
import 'fx_components/manage_accounts/fx_tooltip_new.dart';
import 'fx_components/padding_wrapper.dart';
import 'fx_components/textfield_prefix_icon_widget.dart';
import 'fx_components/wallets_and_statements/fx_calinfo.dart';
import 'fx_components/wallets_and_statements/fx_code_editor.dart';
import 'fx_components/wallets_and_statements/fx_data_table.dart';
import 'fx_components/wallets_and_statements/fx_dropdown_combobox.dart';
import 'fx_components/wallets_and_statements/fx_heading_subheading.dart';
import 'fx_components/wallets_and_statements/fx_ibutton.dart'
    as fx_ibutton
    show IconPosition;
import 'fx_components/wallets_and_statements/fx_ibutton.dart';
import 'fx_components/wallets_and_statements/fx_it_widget.dart';
import 'fx_components/wallets_and_statements/fx_itbutton.dart'
    as fx_itbutton
    show IconPosition;
import 'fx_components/wallets_and_statements/fx_itbutton.dart';
import 'fx_components/wallets_and_statements/fx_mt_dropdown.dart';
import 'fx_components/wallets_and_statements/fx_outlined_button.dart';
import 'fx_components/wallets_and_statements/fx_payment_method_widget.dart';
import 'fx_components/wallets_and_statements/fx_summary_tile.dart';
import 'fx_components/wallets_and_statements/fx_tabbar.dart';
import 'fx_components/wallets_and_statements/fx_tc_widget.dart';
import 'fx_components/wallets_and_statements/fx_ut_button.dart';
import 'widgetbook_support/knob_extensions.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeHandler().initializeTheme();
  runApp(const WidgetbookApp());
}

class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        WidgetbookCategory(
          name: 'Features',
          children: [
            WidgetbookComponent(
              name: 'AccountPlanCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => AccountPlanCard(
                    planName: context.knobs.string(
                      label: 'Plan Name',
                      initialValue: 'Sample Plan Name',
                    ),
                    minimumDeposit: context.knobs.double.slider(
                      label: 'Minimum Deposit',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    features: List.generate(
                      context.knobs.double
                          .slider(
                            label: 'Features count',
                            initialValue: 2.0,
                            min: 0.0,
                            max: 100.0,
                          )
                          .round(),
                      (index) => 'Item $index',
                    ),
                    addAccountButton: const SizedBox.shrink(),
                    isRecommended: context.knobs.boolean(
                      label: 'Is Recommended',
                      initialValue: false,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'NotificationTile',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => NotificationTile(
                    notification: NotificationModel(
                      type: context.knobs.options<NotificationType>(
                        label: 'Notification Type',
                        options: const [
                          Option(
                            label: 'highValueDeal',
                            value: NotificationType.highValueDeal,
                          ),
                          Option(
                            label: 'dealMoved',
                            value: NotificationType.dealMoved,
                          ),
                          Option(
                            label: 'opportunityRisk',
                            value: NotificationType.opportunityRisk,
                          ),
                          Option(
                            label: 'dailySummary',
                            value: NotificationType.dailySummary,
                          ),
                        ],
                        initial: NotificationType.highValueDeal,
                      ),
                      title: context.knobs.string(
                        label: 'Notification title',
                        initialValue: 'High Value Deal',
                      ),
                      description: context.knobs.string(
                        label: 'Notification description',
                        initialValue: 'Approve the pending deal',
                      ),
                      timestamp: DateTime.now(),
                      additionalData: const {"badgeCount": 3},
                    ),
                    onTileTap:
                        context.knobs.boolean(
                          label: 'On Tile Tap Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    showActionsAtBottom: context.knobs.boolean(
                      label: 'Show Actions At Bottom',
                      initialValue: true,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'NotificationTypeIcon',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => NotificationTypeIcon(
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    iconData: context.knobs.options<IconData?>(
                      label: 'Icon Data',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    notificationType: context.knobs.options<NotificationType>(
                      label: 'Notification Type',
                      options: const [
                        Option(
                          label: 'highValueDeal',
                          value: NotificationType.highValueDeal,
                        ),
                        Option(
                          label: 'dealMoved',
                          value: NotificationType.dealMoved,
                        ),
                        Option(
                          label: 'opportunityRisk',
                          value: NotificationType.opportunityRisk,
                        ),
                        Option(
                          label: 'dailySummary',
                          value: NotificationType.dailySummary,
                        ),
                      ],
                      initial: NotificationType.highValueDeal,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'SupportRequestCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => SupportRequestCard(
                    requestModel: RequestModel(
                      category: context.knobs.string(
                        label: 'Request Model category',
                        initialValue: 'Support',
                      ),
                      type: context.knobs.string(
                        label: 'Request Model type',
                        initialValue: 'Account',
                      ),
                      status: context.knobs.string(
                        label: 'Request Model status',
                        initialValue: 'Open',
                      ),
                      createdAt: context.knobs.string(
                        label: 'Request Model created at',
                        initialValue: '2025-01-10',
                      ),
                    ),
                    isSelected: context.knobs.boolean(
                      label: 'Is Selected',
                      initialValue: true,
                    ),
                    onTap: () {},
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedBackgroundColor: context.knobs.options<Color?>(
                      label: 'Selected Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedBorderColor: context.knobs.options<Color?>(
                      label: 'Selected Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    selectedBorderWidth:
                        context.knobs.boolean(
                          label: 'Selected Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Selected Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    contentPadding:
                        context.knobs.boolean(
                          label: 'Content Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Content Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Content Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Content Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Content Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    cardPadding:
                        context.knobs.boolean(
                          label: 'Card Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Card Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Card Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Card Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Card Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    shadowColor: context.knobs.options<Color?>(
                      label: 'Shadow Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    shadowBlurRadius:
                        context.knobs.boolean(
                          label: 'Shadow Blur Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Shadow Blur Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    shadowOffset:
                        context.knobs.boolean(
                          label: 'Shadow Offset Enabled',
                          initialValue: false,
                        )
                        ? Offset(
                            context.knobs.double.slider(
                              label: 'Shadow Offset » X',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            context.knobs.double.slider(
                              label: 'Shadow Offset » Y',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    flagTextStyle:
                        context.knobs.boolean(
                          label: 'Flag Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Flag Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Flag Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Flag Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Flag Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Flag Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Flag Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Flag Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Flag Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    currencyTextStyle:
                        context.knobs.boolean(
                          label: 'Currency Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Currency Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Currency Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Currency Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Currency Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Currency Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Currency Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Currency Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Currency Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    balanceTextStyle:
                        context.knobs.boolean(
                          label: 'Balance Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Balance Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Balance Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Balance Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Balance Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Balance Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Balance Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Balance Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Balance Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    balanceLabelTextStyle:
                        context.knobs.boolean(
                          label: 'Balance Label Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Balance Label Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Balance Label Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Balance Label Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Balance Label Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Balance Label Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label:
                                  'Balance Label Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Balance Label Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Balance Label Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    idTextStyle:
                        context.knobs.boolean(
                          label: 'Id Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Id Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Id Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Id Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Id Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Id Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Id Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Id Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Id Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    createdAtTextStyle:
                        context.knobs.boolean(
                          label: 'Created At Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Created At Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Created At Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Created At Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Created At Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Created At Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Created At Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Created At Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Created At Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    flagCurrencySpacing:
                        context.knobs.boolean(
                          label: 'Flag Currency Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Flag Currency Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    verticalSpacing:
                        context.knobs.boolean(
                          label: 'Vertical Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Vertical Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    horizontalSpacing:
                        context.knobs.boolean(
                          label: 'Horizontal Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Horizontal Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    leftColumnAlignment: context.knobs
                        .options<CrossAxisAlignment?>(
                          label: 'Left Column Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: null,
                        ),
                    mainRowAlignment: context.knobs.options<MainAxisAlignment?>(
                      label: 'Main Row Alignment',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Start', value: MainAxisAlignment.start),
                        Option(
                          label: 'Center',
                          value: MainAxisAlignment.center,
                        ),
                        Option(
                          label: 'SpaceBetween',
                          value: MainAxisAlignment.spaceBetween,
                        ),
                      ],
                      initial: null,
                    ),
                    mainRowCrossAlignment: context.knobs
                        .options<CrossAxisAlignment?>(
                          label: 'Main Row Cross Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: null,
                        ),
                    balancePrefix:
                        context.knobs.boolean(
                          label: 'Balance Prefix Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Balance Prefix',
                            initialValue: 'Balance: ',
                          )
                        : null,
                    idPrefix:
                        context.knobs.boolean(
                          label: 'Id Prefix Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Id Prefix',
                            initialValue: 'ID: ',
                          )
                        : null,
                    balanceDecimalPlaces:
                        context.knobs.boolean(
                          label: 'Balance Decimal Places Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Balance Decimal Places',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    showFlag: context.knobs.options<bool?>(
                      label: 'Show Flag',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    showCurrency: context.knobs.options<bool?>(
                      label: 'Show Currency',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    showBalance: context.knobs.options<bool?>(
                      label: 'Show Balance',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    showId: context.knobs.options<bool?>(
                      label: 'Show Id',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    customFlagWidget:
                        context.knobs.boolean(
                          label: 'Custom Flag Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    customCurrencyWidget:
                        context.knobs.boolean(
                          label: 'Custom Currency Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    customBalanceWidget:
                        context.knobs.boolean(
                          label: 'Custom Balance Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    customStatusWidget:
                        context.knobs.boolean(
                          label: 'Custom Status Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    mobileBreakpoint:
                        context.knobs.boolean(
                          label: 'Mobile Breakpoint Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Mobile Breakpoint',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    statusBackgroundColor: context.knobs.options<Color?>(
                      label: 'Status Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    statusColor: context.knobs.options<Color?>(
                      label: 'Status Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        WidgetbookCategory(
          name: 'Fx Components',
          children: [
            WidgetbookComponent(
              name: 'AddActionText',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => AddActionText(
                    text:
                        context.knobs.boolean(
                          label: 'Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Text',
                            initialValue: 'Sample Text',
                          )
                        : null,
                    onPressed: () {},
                    style:
                        context.knobs.boolean(
                          label: 'Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    fontSize:
                        context.knobs.boolean(
                          label: 'Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    fontWeight: context.knobs.options<FontWeight?>(
                      label: 'Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    textColor: context.knobs.options<Color?>(
                      label: 'Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    textHeight:
                        context.knobs.boolean(
                          label: 'Text Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Text Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    crossAxisAlignment: context.knobs
                        .options<CrossAxisAlignment?>(
                          label: 'Cross Axis Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: null,
                        ),
                    mainAxisAlignment: context.knobs
                        .options<MainAxisAlignment?>(
                          label: 'Main Axis Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: MainAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: MainAxisAlignment.center,
                            ),
                            Option(
                              label: 'SpaceBetween',
                              value: MainAxisAlignment.spaceBetween,
                            ),
                          ],
                          initial: null,
                        ),
                    splashColor: context.knobs.options<Color?>(
                      label: 'Splash Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    highlightColor: context.knobs.options<Color?>(
                      label: 'Highlight Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    margin:
                        context.knobs.boolean(
                          label: 'Margin Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Margin » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Margin » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Margin » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Margin » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    prefix:
                        context.knobs.boolean(
                          label: 'Prefix Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    prefixText:
                        context.knobs.boolean(
                          label: 'Prefix Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Prefix Text',
                            initialValue: 'Sample Prefix Text',
                          )
                        : null,
                    prefixTextStyle:
                        context.knobs.boolean(
                          label: 'Prefix Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Prefix Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Prefix Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Prefix Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Prefix Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Prefix Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Prefix Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Prefix Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Prefix Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    spaceBetweenPrefixAndText: context.knobs.double.slider(
                      label: 'Space Between Prefix And Text',
                      initialValue: 4.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    suffix:
                        context.knobs.boolean(
                          label: 'Suffix Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    suffixText:
                        context.knobs.boolean(
                          label: 'Suffix Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Suffix Text',
                            initialValue: 'Sample Suffix Text',
                          )
                        : null,
                    suffixTextStyle:
                        context.knobs.boolean(
                          label: 'Suffix Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Suffix Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Suffix Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Suffix Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Suffix Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Suffix Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Suffix Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Suffix Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Suffix Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    spaceBetweenTextAndSuffix: context.knobs.double.slider(
                      label: 'Space Between Text And Suffix',
                      initialValue: 4.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    underlineEnabled: context.knobs.boolean(
                      label: 'Underline Enabled',
                      initialValue: true,
                    ),
                    underlineGap: context.knobs.double.slider(
                      label: 'Underline Gap',
                      initialValue: 2.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    underlineThickness: context.knobs.double.slider(
                      label: 'Underline Thickness',
                      initialValue: 1.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    underlineColor: context.knobs.options<Color?>(
                      label: 'Underline Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'CustomButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => CustomButton(
                    label: context.knobs.string(
                      label: 'Label',
                      initialValue: 'Sample Label',
                    ),
                    onPressed:
                        context.knobs.boolean(
                          label: 'Enable onPressed',
                          initialValue: true,
                        )
                        ? () {}
                        : null,
                    prefixIcon:
                        context.knobs.boolean(
                          label: 'Show Prefix Icon',
                          initialValue: false,
                        )
                        ? const Icon(Icons.arrow_back)
                        : null,
                    suffixIcon:
                        context.knobs.boolean(
                          label: 'Show Suffix Icon',
                          initialValue: false,
                        )
                        ? const Icon(Icons.arrow_forward)
                        : null,
                    height: context.knobs.double.slider(
                      label: 'Height',
                      initialValue: 48,
                      min: 0,
                      max: 160,
                    ),
                    isDisabled: context.knobs.boolean(
                      label: 'Is Disabled',
                      initialValue: false,
                    ),
                    width: context.knobs.double.slider(
                      label: 'Width',
                      initialValue: 200,
                      min: 0,
                      max: 400,
                    ),
                    isFullWidth: context.knobs.boolean(
                      label: 'Is Full Width',
                      initialValue: true,
                    ),
                    onDisabledPressed:
                        context.knobs.boolean(
                          label: 'Enable onDisabledPressed',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    theme: CustomButtonTheme(
                      backgroundColor: context.knobs.options<Color?>(
                        label: 'Theme Background Color',
                        options: const [
                          Option(label: 'Default', value: null),
                          Option(label: 'Primary', value: Colors.blue),
                          Option(label: 'Green', value: Colors.green),
                          Option(label: 'Grey', value: Colors.grey),
                        ],
                        initial: null,
                      ),
                      elevation: context.knobs.double.slider(
                        label: 'Theme Elevation',
                        initialValue: 2.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      borderRadius: context.knobs.double.slider(
                        label: 'Theme Border Radius',
                        initialValue: 12.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      height: context.knobs.double.slider(
                        label: 'Theme Height',
                        initialValue: 48.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bgGradient:
                          context.knobs.boolean(
                            label: 'Use Background Gradient',
                            initialValue: false,
                          )
                          ? const LinearGradient(
                              colors: [Colors.blue, Colors.purple],
                            )
                          : null,
                      borderGradient:
                          context.knobs.boolean(
                            label: 'Use Border Gradient',
                            initialValue: false,
                          )
                          ? const LinearGradient(
                              colors: [Colors.orange, Colors.red],
                            )
                          : null,
                      borderWidth: context.knobs.double.slider(
                        label: 'Theme Border Width',
                        initialValue: 1.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: context.knobs.double.slider(
                          label: 'Theme Horizontal Padding',
                          initialValue: 16.0,
                          min: 0.0,
                          max: 100.0,
                        ),
                        vertical: context.knobs.double.slider(
                          label: 'Theme Vertical Padding',
                          initialValue: 12.0,
                          min: 0.0,
                          max: 100.0,
                        ),
                      ),
                      borderSide:
                          context.knobs.boolean(
                            label: 'Use Theme BorderSide',
                            initialValue: false,
                          )
                          ? BorderSide(
                              color: context.knobs.options<Color>(
                                label: 'Theme BorderSide Color',
                                options: const [
                                  Option(label: 'Blue', value: Colors.blue),
                                  Option(label: 'Green', value: Colors.green),
                                  Option(label: 'Red', value: Colors.red),
                                  Option(label: 'Grey', value: Colors.grey),
                                ],
                                initial: Colors.blue,
                              ),
                              width: context.knobs.double.slider(
                                label: 'Theme BorderSide Width',
                                initialValue: 1.0,
                                min: 0.0,
                                max: 100.0,
                              ),
                            )
                          : null,
                      textStyle: TextStyle(
                        fontSize: context.knobs.double.slider(
                          label: 'Theme Text Size',
                          initialValue: 14.0,
                          min: 0.0,
                          max: 100.0,
                        ),
                        fontWeight: context.knobs.options<FontWeight>(
                          label: 'Theme Text Weight',
                          options: const [
                            Option(label: '400', value: FontWeight.w400),
                            Option(label: '500', value: FontWeight.w500),
                            Option(label: '600', value: FontWeight.w600),
                            Option(label: '700', value: FontWeight.w700),
                          ],
                          initial: FontWeight.w600,
                        ),
                        color: context.knobs.options<Color>(
                          label: 'Theme Text Color',
                          options: const [
                            Option(label: 'White', value: Colors.white),
                            Option(label: 'Black', value: Colors.black),
                            Option(label: 'Blue', value: Colors.blue),
                            Option(label: 'Red', value: Colors.red),
                          ],
                          initial: Colors.white,
                        ),
                      ),
                      textAlign: context.knobs.options<MainAxisAlignment>(
                        label: 'Theme Text Align',
                        options: const [
                          Option(
                            label: 'Start',
                            value: MainAxisAlignment.start,
                          ),
                          Option(
                            label: 'Center',
                            value: MainAxisAlignment.center,
                          ),
                          Option(label: 'End', value: MainAxisAlignment.end),
                          Option(
                            label: 'SpaceBetween',
                            value: MainAxisAlignment.spaceBetween,
                          ),
                        ],
                        initial: MainAxisAlignment.center,
                      ),
                    ),
                    isLoading: context.knobs.boolean(
                      label: 'Is Loading',
                      initialValue: false,
                    ),
                    showCircularLoader: context.knobs.boolean(
                      label: 'Show Circular Loader',
                      initialValue: false,
                    ),
                    disabledPressedCallback:
                        context.knobs.boolean(
                          label: 'Enable disabled callback',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    padding: EdgeInsets.symmetric(
                      horizontal: context.knobs.double.slider(
                        label: 'Horizontal Padding',
                        initialValue: 16,
                        min: 0,
                        max: 48,
                      ),
                      vertical: context.knobs.double.slider(
                        label: 'Vertical Padding',
                        initialValue: 12,
                        min: 0,
                        max: 32,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxAccountTypeCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxAccountTypeCard(
                    title: context.knobs.string(
                      label: 'Title',
                      initialValue: 'Sample Title',
                    ),
                    subtitle:
                        context.knobs.boolean(
                          label: 'Subtitle Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Subtitle',
                            initialValue: 'Sample Subtitle',
                          )
                        : null,
                    features: List.generate(
                      context.knobs.double
                          .slider(
                            label: 'Features count',
                            initialValue: 2.0,
                            min: 0.0,
                            max: 100.0,
                          )
                          .round(),
                      (index) => 'Item $index',
                    ),
                    onAddTap:
                        context.knobs.boolean(
                          label: 'On Add Tap Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    isSelected: context.knobs.boolean(
                      label: 'Is Selected',
                      initialValue: false,
                    ),
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    constraints:
                        context.knobs.boolean(
                          label: 'Constraints Enabled',
                          initialValue: false,
                        )
                        ? const BoxConstraints()
                        : null,
                    titleStyle:
                        context.knobs.boolean(
                          label: 'Title Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Title Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Title Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Title Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Title Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Title Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Title Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Title Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Title Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    subtitleStyle:
                        context.knobs.boolean(
                          label: 'Subtitle Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Subtitle Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Subtitle Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Subtitle Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Subtitle Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Subtitle Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Subtitle Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Subtitle Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Subtitle Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    buttonText:
                        context.knobs.boolean(
                          label: 'Button Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Button Text',
                            initialValue: 'Sample Button Text',
                          )
                        : null,
                    buttonTextStyle:
                        context.knobs.boolean(
                          label: 'Button Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Button Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Button Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Button Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Button Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Button Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Button Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Button Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Button Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    buttonColor: context.knobs.options<Color?>(
                      label: 'Button Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    buttonBorderColor: context.knobs.options<Color?>(
                      label: 'Button Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    buttonIcon: context.knobs.options<IconData?>(
                      label: 'Button Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    featureTextStyle:
                        context.knobs.boolean(
                          label: 'Feature Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Feature Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Feature Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Feature Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Feature Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Feature Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Feature Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Feature Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Feature Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    featureIconColor: context.knobs.options<Color?>(
                      label: 'Feature Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    featureIcon: context.knobs.options<IconData?>(
                      label: 'Feature Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    featureIconSize:
                        context.knobs.boolean(
                          label: 'Feature Icon Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Feature Icon Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    spacingAfterTitle:
                        context.knobs.boolean(
                          label: 'Spacing After Title Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Spacing After Title',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    spacingBeforeFeatures:
                        context.knobs.boolean(
                          label: 'Spacing Before Features Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Spacing Before Features',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    featureItemSpacing:
                        context.knobs.boolean(
                          label: 'Feature Item Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Feature Item Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxActionButtons',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxActionButtons(
                    onCancel:
                        context.knobs.boolean(
                          label: 'On Cancel Provided',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    onApprove:
                        context.knobs.boolean(
                          label: 'On Approve Provided',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    cancelTextStyle:
                        context.knobs.boolean(
                          label: 'Cancel Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Cancel Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Cancel Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Cancel Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Cancel Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Cancel Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Cancel Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Cancel Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Cancel Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    approveTextStyle:
                        context.knobs.boolean(
                          label: 'Approve Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Approve Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Approve Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Approve Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Approve Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Approve Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Approve Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Approve Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Approve Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    cancelLabel: context.knobs.string(
                      label: 'Cancel Label',
                      initialValue: 'Cancel',
                    ),
                    approveLabel: context.knobs.string(
                      label: 'Approve Label',
                      initialValue: 'Approve',
                    ),
                    contentPadding:
                        context.knobs.boolean(
                          label: 'Content Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Content Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Content Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Content Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Content Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    cancelButtonBorder: null,
                    approveButtonBorder: null,
                    approveButtonColor: context.knobs.options<Color?>(
                      label: 'Approve Button Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    disabledApproveButtonColor: context.knobs.options<Color?>(
                      label: 'Disabled Approve Button Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    isExpandible: context.knobs.boolean(
                      label: 'Is Expandible',
                      initialValue: false,
                    ),
                    isLoading: context.knobs.boolean(
                      label: 'Is Loading',
                      initialValue: false,
                    ),
                    loadingIndicator:
                        context.knobs.boolean(
                          label: 'Loading Indicator Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    maxHeight: context.knobs.double.slider(
                      label: 'Max Height',
                      initialValue: 40.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxAmountCell',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxAmountCell(
                    amount: context.knobs.string(
                      label: 'Amount',
                      initialValue: 'Sample Amount',
                    ),
                    type: context.knobs.options<FxTransactionType>(
                      label: 'Type',
                      options: const [
                        Option(
                          label: 'withdrawal',
                          value: FxTransactionType.withdrawal,
                        ),
                        Option(
                          label: 'refund',
                          value: FxTransactionType.refund,
                        ),
                        Option(
                          label: 'deposit',
                          value: FxTransactionType.deposit,
                        ),
                        Option(
                          label: 'neutral',
                          value: FxTransactionType.neutral,
                        ),
                      ],
                      initial: FxTransactionType.withdrawal,
                    ),
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxButton(
                    text:
                        context.knobs.boolean(
                          label: 'Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Text',
                            initialValue: 'Sample Text',
                          )
                        : null,
                    onPressed:
                        context.knobs.boolean(
                          label: 'On Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    isDisabled: context.knobs.boolean(
                      label: 'Is Disabled',
                      initialValue: false,
                    ),
                    isProcessing: context.knobs.boolean(
                      label: 'Is Processing',
                      initialValue: false,
                    ),
                    loadingIndicator:
                        context.knobs.boolean(
                          label: 'Loading Indicator Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 40.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 4.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    padding: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Padding » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Padding » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Padding » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Padding » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    icon:
                        context.knobs.boolean(
                          label: 'Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    iconSize: context.knobs.double.slider(
                      label: 'Icon Size',
                      initialValue: 24.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    gap: context.knobs.double.slider(
                      label: 'Gap',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    gradient: null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    textColor: context.knobs.options<Color?>(
                      label: 'Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    isFullWidth: context.knobs.boolean(
                      label: 'Is Full Width',
                      initialValue: false,
                    ),
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    elevation: context.knobs.double.slider(
                      label: 'Elevation',
                      initialValue: 2.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    isCircle: context.knobs.boolean(
                      label: 'Is Circle',
                      initialValue: false,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxCalinfo',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxCalinfo(
                    value: context.knobs.string(
                      label: 'Value',
                      initialValue: 'Sample Value',
                    ),
                    label: context.knobs.string(
                      label: 'Label',
                      initialValue: 'Sample Label',
                    ),
                    showInfoIcon: context.knobs.boolean(
                      label: 'Show Info Icon',
                      initialValue: false,
                    ),
                    onInfoPressed:
                        context.knobs.boolean(
                          label: 'On Info Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    backgroundColor: context.knobs.options<Color>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    valueTextColor: context.knobs.options<Color>(
                      label: 'Value Text Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    labelTextColor: context.knobs.options<Color>(
                      label: 'Label Text Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    infoIconColor: context.knobs.options<Color?>(
                      label: 'Info Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth: context.knobs.double.slider(
                      label: 'Border Width',
                      initialValue: 1.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    valueFontSize: context.knobs.double.slider(
                      label: 'Value Font Size',
                      initialValue: 18.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    labelFontSize: context.knobs.double.slider(
                      label: 'Label Font Size',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    valueFontWeight: context.knobs.options<FontWeight>(
                      label: 'Value Font Weight',
                      options: const [
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: FontWeight.w600,
                    ),
                    labelFontWeight: context.knobs.options<FontWeight>(
                      label: 'Label Font Weight',
                      options: const [
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: FontWeight.w600,
                    ),
                    horizontalPadding: context.knobs.double.slider(
                      label: 'Horizontal Padding',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    verticalPadding: context.knobs.double.slider(
                      label: 'Vertical Padding',
                      initialValue: 10.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    verticalSpacing: context.knobs.double.slider(
                      label: 'Vertical Spacing',
                      initialValue: 6.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    infoIconSize: context.knobs.double.slider(
                      label: 'Info Icon Size',
                      initialValue: 14.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    labelIconSpacing: context.knobs.double.slider(
                      label: 'Label Icon Spacing',
                      initialValue: 3.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    showRightSpacing: context.knobs.boolean(
                      label: 'Show Right Spacing',
                      initialValue: false,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxChip',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxChip(
                    onDeleted:
                        context.knobs.boolean(
                          label: 'On Deleted Provided',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    labelText: context.knobs.string(
                      label: 'Label Text',
                      initialValue: 'Sample Label Text',
                    ),
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    deleteIconUrl:
                        context.knobs.boolean(
                          label: 'Delete Icon Url Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Delete Icon Url',
                            initialValue: 'Sample Delete Icon Url',
                          )
                        : null,
                    deleteButtonTooltipMessage:
                        context.knobs.boolean(
                          label: 'Delete Button Tooltip Message Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Delete Button Tooltip Message',
                            initialValue:
                                'Sample Delete Button Tooltip Message',
                          )
                        : null,
                    onChipTap:
                        context.knobs.boolean(
                          label: 'On Chip Tap Provided',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 1.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderStyle: BorderStyle.solid,
                    labelTextStyle:
                        context.knobs.boolean(
                          label: 'Label Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Label Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Label Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Label Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Label Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Label Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Label Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Label Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Label Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    labelPadding:
                        context.knobs.boolean(
                          label: 'Label Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Label Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Label Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Label Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Label Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    visualDensity: null,
                    materialTapTargetSize: null,
                    elevation:
                        context.knobs.boolean(
                          label: 'Elevation Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Elevation',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    shadowColor: context.knobs.options<Color?>(
                      label: 'Shadow Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    surfaceTintColor: context.knobs.options<Color?>(
                      label: 'Surface Tint Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxCodeEditor',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxCodeEditor(
                    code: context.knobs.string(
                      label: 'Code',
                      initialValue: 'Sample Code',
                    ),
                    language: context.knobs.string(
                      label: 'Language',
                      initialValue: 'javascript',
                    ),
                    fontSize: context.knobs.double.slider(
                      label: 'Font Size',
                      initialValue: 14.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    lineHeight: context.knobs.double.slider(
                      label: 'Line Height',
                      initialValue: 1.4,
                      min: 0.0,
                      max: 100.0,
                    ),
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    textColor: context.knobs.options<Color?>(
                      label: 'Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    lineNumberColor: context.knobs.options<Color?>(
                      label: 'Line Number Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    lineNumberBackgroundColor: context.knobs.options<Color?>(
                      label: 'Line Number Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    lineNumberTextStyle:
                        context.knobs.boolean(
                          label: 'Line Number Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Line Number Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Line Number Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Line Number Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Line Number Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Line Number Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Line Number Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Line Number Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Line Number Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    codeTextStyle:
                        context.knobs.boolean(
                          label: 'Code Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Code Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Code Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Code Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Code Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Code Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Code Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Code Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Code Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    maxLines:
                        context.knobs.boolean(
                          label: 'Max Lines Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Max Lines',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    showLineNumbers: context.knobs.boolean(
                      label: 'Show Line Numbers',
                      initialValue: true,
                    ),
                    lineNumberWidth: context.knobs.double.slider(
                      label: 'Line Number Width',
                      initialValue: 60.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    isReadOnly: context.knobs.boolean(
                      label: 'Is Read Only',
                      initialValue: true,
                    ),
                    onCodeChanged:
                        context.knobs.boolean(
                          label: 'On Code Changed Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxDataTable',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxDataTable(
                    columns: const [
                      FxDataColumn(label: 'Column 1'),
                      FxDataColumn(label: 'Column 2'),
                    ],
                    rows: const [
                      FxDataRow(cells: [FxDataCell(text: 'Row 1')]),
                      FxDataRow(cells: [FxDataCell(text: 'Row 2')]),
                    ],
                    headerBackgroundColor: context.knobs.options<Color?>(
                      label: 'Header Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    headerTextStyle:
                        context.knobs.boolean(
                          label: 'Header Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Header Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Header Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Header Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Header Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Header Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Header Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Header Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Header Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    rowBackgroundColor: context.knobs.options<Color?>(
                      label: 'Row Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    alternateRowBackgroundColor: context.knobs.options<Color?>(
                      label: 'Alternate Row Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    cellPadding:
                        context.knobs.boolean(
                          label: 'Cell Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Cell Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Cell Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Cell Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Cell Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    rowHeight:
                        context.knobs.boolean(
                          label: 'Row Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Row Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    headerHeight:
                        context.knobs.boolean(
                          label: 'Header Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Header Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    sortable: context.knobs.boolean(
                      label: 'Sortable',
                      initialValue: true,
                    ),
                    onSort:
                        context.knobs.boolean(
                          label: 'On Sort Provided',
                          initialValue: false,
                        )
                        ? (_, _1) => throw UnimplementedError()
                        : null,
                    onRowTap:
                        context.knobs.boolean(
                          label: 'On Row Tap Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    showActionColumn: context.knobs.boolean(
                      label: 'Show Action Column',
                      initialValue: true,
                    ),
                    actionColumnTitle:
                        context.knobs.boolean(
                          label: 'Action Column Title Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Action Column Title',
                            initialValue: 'Sample Action Column Title',
                          )
                        : null,
                    onActionTap:
                        context.knobs.boolean(
                          label: 'On Action Tap Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    autoResize: context.knobs.boolean(
                      label: 'Auto Resize',
                      initialValue: true,
                    ),
                    showRowDividers: context.knobs.boolean(
                      label: 'Show Row Dividers',
                      initialValue: false,
                    ),
                    autoTextResize: context.knobs.boolean(
                      label: 'Auto Text Resize',
                      initialValue: false,
                    ),
                    minTextSize: context.knobs.double.slider(
                      label: 'Min Text Size',
                      initialValue: 10.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    maxTextSize: context.knobs.double.slider(
                      label: 'Max Text Size',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    columnColors:
                        context.knobs.boolean(
                          label: 'Column Colors Enabled',
                          initialValue: false,
                        )
                        ? const {}
                        : null,
                    cellColors:
                        context.knobs.boolean(
                          label: 'Cell Colors Enabled',
                          initialValue: false,
                        )
                        ? const {}
                        : null,
                    colorFunction:
                        context.knobs.boolean(
                          label: 'Color Function Provided',
                          initialValue: false,
                        )
                        ? (_, _1, _2) => throw UnimplementedError()
                        : null,
                    defaultTextColor: context.knobs.options<Color?>(
                      label: 'Default Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    defaultFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Default Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    defaultFontSize:
                        context.knobs.boolean(
                          label: 'Default Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Default Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    sortIconSize: context.knobs.double.slider(
                      label: 'Sort Icon Size',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    actionIconSize: context.knobs.double.slider(
                      label: 'Action Icon Size',
                      initialValue: 20.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    headerFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Header Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    headerTextColor: context.knobs.options<Color?>(
                      label: 'Header Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    headerIconColor: context.knobs.options<Color?>(
                      label: 'Header Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    sortAscendingIcon: context.knobs.options<IconData?>(
                      label: 'Sort Ascending Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    sortDescendingIcon: context.knobs.options<IconData?>(
                      label: 'Sort Descending Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    actionIcon: context.knobs.options<IconData?>(
                      label: 'Action Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxDateTimeCell',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxDateTimeCell(
                    date: context.knobs.string(
                      label: 'Date',
                      initialValue: 'Sample Date',
                    ),
                    time: context.knobs.string(
                      label: 'Time',
                      initialValue: 'Sample Time',
                    ),
                    dateStyle:
                        context.knobs.boolean(
                          label: 'Date Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Date Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Date Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Date Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Date Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Date Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Date Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Date Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Date Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    timeStyle:
                        context.knobs.boolean(
                          label: 'Time Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Time Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Time Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Time Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Time Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Time Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Time Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Time Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Time Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxDropdownComboBox',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxDropdownComboBox(
                    label: context.knobs.string(
                      label: 'Label',
                      initialValue: 'Sample Label',
                    ),
                    options: const [
                      FxDropdownOption(
                        accountNumber: '879991',
                        displayText: 'Arohan Financial',
                        balance: '1,000',
                      ),
                      FxDropdownOption(
                        accountNumber: '123456',
                        displayText: 'Bridge Bank',
                        balance: '850',
                      ),
                    ],
                    value: FxDropdownOption(
                      accountNumber: context.knobs.string(
                        label: 'Value account',
                        initialValue: '879991',
                      ),
                      displayText: context.knobs.string(
                        label: 'Value display',
                        initialValue: 'Arohan Financial',
                      ),
                      balance: context.knobs.string(
                        label: 'Value balance',
                        initialValue: '1,000',
                      ),
                      bankName: context.knobs.string(
                        label: 'Value bank',
                        initialValue: 'Bridge Bank',
                      ),
                    ),
                    onChanged:
                        context.knobs.boolean(
                          label: 'On Changed Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    labelTextStyle:
                        context.knobs.boolean(
                          label: 'Label Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Label Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Label Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Label Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Label Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Label Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Label Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Label Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Label Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    dropdownTextStyle:
                        context.knobs.boolean(
                          label: 'Dropdown Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Dropdown Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Dropdown Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Dropdown Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Dropdown Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Dropdown Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Dropdown Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Dropdown Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Dropdown Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    balanceTextStyle:
                        context.knobs.boolean(
                          label: 'Balance Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Balance Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Balance Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Balance Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Balance Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Balance Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Balance Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Balance Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Balance Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    iconSize:
                        context.knobs.boolean(
                          label: 'Icon Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Icon Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dropdownIcon: context.knobs.options<IconData?>(
                      label: 'Dropdown Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    dropdownHeight:
                        context.knobs.boolean(
                          label: 'Dropdown Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Dropdown Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    dropdownWidth:
                        context.knobs.boolean(
                          label: 'Dropdown Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Dropdown Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    dropdownBackgroundColor: context.knobs.options<Color?>(
                      label: 'Dropdown Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dropdownBorderColor: context.knobs.options<Color?>(
                      label: 'Dropdown Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dropdownBorderRadius:
                        context.knobs.boolean(
                          label: 'Dropdown Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Dropdown Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    itemTextStyle:
                        context.knobs.boolean(
                          label: 'Item Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Item Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Item Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Item Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Item Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Item Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Item Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Item Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Item Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    itemHeight:
                        context.knobs.boolean(
                          label: 'Item Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Item Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    showSearch: context.knobs.boolean(
                      label: 'Show Search',
                      initialValue: true,
                    ),
                    searchHint:
                        context.knobs.boolean(
                          label: 'Search Hint Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Search Hint',
                            initialValue: 'Sample Search Hint',
                          )
                        : null,
                    showBalance: context.knobs.boolean(
                      label: 'Show Balance',
                      initialValue: true,
                    ),
                    balanceLabel:
                        context.knobs.boolean(
                          label: 'Balance Label Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Balance Label',
                            initialValue: 'Sample Balance Label',
                          )
                        : null,
                    balanceValue:
                        context.knobs.boolean(
                          label: 'Balance Value Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Balance Value',
                            initialValue: 'Sample Balance Value',
                          )
                        : null,
                    balanceAlignment: context.knobs.options<TextAlign?>(
                      label: 'Balance Alignment',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Start', value: TextAlign.start),
                        Option(label: 'Center', value: TextAlign.center),
                        Option(label: 'End', value: TextAlign.end),
                      ],
                      initial: null,
                    ),
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxHeadingSubheading',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxHeadingSubheading(
                    heading: context.knobs.string(
                      label: 'Heading',
                      initialValue: 'Sample Heading',
                    ),
                    subheading: context.knobs.string(
                      label: 'Subheading',
                      initialValue: 'Sample Subheading',
                    ),
                    theme: null,
                    headingColor: context.knobs.options<Color?>(
                      label: 'Heading Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    headingFontSize:
                        context.knobs.boolean(
                          label: 'Heading Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Heading Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    headingFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Heading Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    headingFontStyle: context.knobs.options<FontStyle?>(
                      label: 'Heading Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    headingLetterSpacing:
                        context.knobs.boolean(
                          label: 'Heading Letter Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Heading Letter Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    headingWordSpacing:
                        context.knobs.boolean(
                          label: 'Heading Word Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Heading Word Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    headingTextDecoration: context.knobs
                        .options<TextDecoration?>(
                          label: 'Heading Text Decoration',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(label: 'None', value: TextDecoration.none),
                            Option(
                              label: 'Underline',
                              value: TextDecoration.underline,
                            ),
                            Option(
                              label: 'LineThrough',
                              value: TextDecoration.lineThrough,
                            ),
                          ],
                          initial: null,
                        ),
                    headingDecorationColor: context.knobs.options<Color?>(
                      label: 'Heading Decoration Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    headingDecorationStyle: context.knobs
                        .options<TextDecorationStyle?>(
                          label: 'Heading Decoration Style',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Solid',
                              value: TextDecorationStyle.solid,
                            ),
                            Option(
                              label: 'Double',
                              value: TextDecorationStyle.double,
                            ),
                            Option(
                              label: 'Dotted',
                              value: TextDecorationStyle.dotted,
                            ),
                            Option(
                              label: 'Dashed',
                              value: TextDecorationStyle.dashed,
                            ),
                            Option(
                              label: 'Wavy',
                              value: TextDecorationStyle.wavy,
                            ),
                          ],
                          initial: null,
                        ),
                    headingDecorationThickness:
                        context.knobs.boolean(
                          label: 'Heading Decoration Thickness Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Heading Decoration Thickness',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    subheadingColor: context.knobs.options<Color?>(
                      label: 'Subheading Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    subheadingFontSize:
                        context.knobs.boolean(
                          label: 'Subheading Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Subheading Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    subheadingFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Subheading Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    subheadingFontStyle: context.knobs.options<FontStyle?>(
                      label: 'Subheading Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    subheadingLetterSpacing:
                        context.knobs.boolean(
                          label: 'Subheading Letter Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Subheading Letter Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    subheadingWordSpacing:
                        context.knobs.boolean(
                          label: 'Subheading Word Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Subheading Word Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    subheadingTextDecoration: context.knobs
                        .options<TextDecoration?>(
                          label: 'Subheading Text Decoration',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(label: 'None', value: TextDecoration.none),
                            Option(
                              label: 'Underline',
                              value: TextDecoration.underline,
                            ),
                            Option(
                              label: 'LineThrough',
                              value: TextDecoration.lineThrough,
                            ),
                          ],
                          initial: null,
                        ),
                    subheadingDecorationColor: context.knobs.options<Color?>(
                      label: 'Subheading Decoration Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    subheadingDecorationStyle: context.knobs
                        .options<TextDecorationStyle?>(
                          label: 'Subheading Decoration Style',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Solid',
                              value: TextDecorationStyle.solid,
                            ),
                            Option(
                              label: 'Double',
                              value: TextDecorationStyle.double,
                            ),
                            Option(
                              label: 'Dotted',
                              value: TextDecorationStyle.dotted,
                            ),
                            Option(
                              label: 'Dashed',
                              value: TextDecorationStyle.dashed,
                            ),
                            Option(
                              label: 'Wavy',
                              value: TextDecorationStyle.wavy,
                            ),
                          ],
                          initial: null,
                        ),
                    subheadingDecorationThickness:
                        context.knobs.boolean(
                          label: 'Subheading Decoration Thickness Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Subheading Decoration Thickness',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxIButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxIButton(
                    text: context.knobs.string(
                      label: 'Text',
                      initialValue: 'Sample Text',
                    ),
                    onPressed:
                        context.knobs.boolean(
                          label: 'On Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    icon:
                        context.knobs.boolean(
                          label: 'Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    imageAsset:
                        context.knobs.boolean(
                          label: 'Image Asset Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Image Asset',
                            initialValue: 'Sample Image Asset',
                          )
                        : null,
                    svgAsset:
                        context.knobs.boolean(
                          label: 'Svg Asset Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Svg Asset',
                            initialValue: 'Sample Svg Asset',
                          )
                        : null,
                    imageUrl:
                        context.knobs.boolean(
                          label: 'Image Url Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Image Url',
                            initialValue: 'Sample Image Url',
                          )
                        : null,
                    iconPosition: context.knobs
                        .options<fx_ibutton.IconPosition>(
                          label: 'Icon Position',
                          options: const [
                            Option(
                              label: 'left',
                              value: fx_ibutton.IconPosition.left,
                            ),
                            Option(
                              label: 'right',
                              value: fx_ibutton.IconPosition.right,
                            ),
                          ],
                          initial: fx_ibutton.IconPosition.left,
                        ),
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    backgroundGradient:
                        context.knobs.boolean(
                          label: 'Background Gradient Enabled',
                          initialValue: false,
                        )
                        ? const LinearGradient(
                            colors: [Colors.blue, Colors.purple],
                          )
                        : null,
                    textColor: context.knobs.options<Color?>(
                      label: 'Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth: context.knobs.double.slider(
                      label: 'Border Width',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    fontSize: context.knobs.double.slider(
                      label: 'Font Size',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    fontWeight: context.knobs.options<FontWeight>(
                      label: 'Font Weight',
                      options: const [
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: FontWeight.w600,
                    ),
                    fontStyle: context.knobs.options<FontStyle>(
                      label: 'Font Style',
                      options: const [
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: FontStyle.normal,
                    ),
                    textDecoration: context.knobs.options<TextDecoration>(
                      label: 'Text Decoration',
                      options: const [
                        Option(label: 'None', value: TextDecoration.none),
                        Option(
                          label: 'Underline',
                          value: TextDecoration.underline,
                        ),
                        Option(
                          label: 'LineThrough',
                          value: TextDecoration.lineThrough,
                        ),
                      ],
                      initial: TextDecoration.none,
                    ),
                    letterSpacing: context.knobs.double.slider(
                      label: 'Letter Spacing',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    wordSpacing: context.knobs.double.slider(
                      label: 'Word Spacing',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    textHeight:
                        context.knobs.boolean(
                          label: 'Text Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Text Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    horizontalPadding: context.knobs.double.slider(
                      label: 'Horizontal Padding',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    verticalPadding: context.knobs.double.slider(
                      label: 'Vertical Padding',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    iconSize: context.knobs.double.slider(
                      label: 'Icon Size',
                      initialValue: 20.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    iconTextSpacing: context.knobs.double.slider(
                      label: 'Icon Text Spacing',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    elevation: context.knobs.double.slider(
                      label: 'Elevation',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    shadowColor: context.knobs.options<Color?>(
                      label: 'Shadow Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    shadowBlurRadius: context.knobs.double.slider(
                      label: 'Shadow Blur Radius',
                      initialValue: 4.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    shadowOffset: Offset(
                      context.knobs.double.slider(
                        label: 'Shadow Offset » X',
                        initialValue: 0.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      context.knobs.double.slider(
                        label: 'Shadow Offset » Y',
                        initialValue: 0.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    isDisabled: context.knobs.boolean(
                      label: 'Is Disabled',
                      initialValue: false,
                    ),
                    isLoading: context.knobs.boolean(
                      label: 'Is Loading',
                      initialValue: false,
                    ),
                    loadingWidget:
                        context.knobs.boolean(
                          label: 'Loading Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    state: context.knobs.options<ButtonState>(
                      label: 'State',
                      options: const [
                        Option(label: 'normal', value: ButtonState.normal),
                        Option(label: 'pressed', value: ButtonState.pressed),
                        Option(label: 'hover', value: ButtonState.hover),
                        Option(label: 'disabled', value: ButtonState.disabled),
                      ],
                      initial: ButtonState.normal,
                    ),
                    theme: null,
                    animationDuration: context.knobs.options<Duration>(
                      label: 'Animation Duration',
                      options: const [
                        Option(
                          label: '100 ms',
                          value: Duration(milliseconds: 100),
                        ),
                        Option(
                          label: '200 ms',
                          value: Duration(milliseconds: 200),
                        ),
                        Option(
                          label: '400 ms',
                          value: Duration(milliseconds: 400),
                        ),
                      ],
                      initial: Duration(milliseconds: 200),
                    ),
                    enablePressAnimation: context.knobs.boolean(
                      label: 'Enable Press Animation',
                      initialValue: true,
                    ),
                    pressScale: context.knobs.double.slider(
                      label: 'Press Scale',
                      initialValue: 0.95,
                      min: 0.0,
                      max: 100.0,
                    ),
                    enableRipple: context.knobs.boolean(
                      label: 'Enable Ripple',
                      initialValue: true,
                    ),
                    rippleColor: context.knobs.options<Color?>(
                      label: 'Ripple Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    isFullWidth: context.knobs.boolean(
                      label: 'Is Full Width',
                      initialValue: false,
                    ),
                    customShape:
                        context.knobs.boolean(
                          label: 'Custom Shape Enabled',
                          initialValue: false,
                        )
                        ? RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          )
                        : null,
                    showGlow: context.knobs.boolean(
                      label: 'Show Glow',
                      initialValue: false,
                    ),
                    glowColor: context.knobs.options<Color?>(
                      label: 'Glow Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    glowBlurRadius: context.knobs.double.slider(
                      label: 'Glow Blur Radius',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxITButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxITButton(
                    text: context.knobs.string(
                      label: 'Text',
                      initialValue: 'Sample Text',
                    ),
                    onPressed:
                        context.knobs.boolean(
                          label: 'On Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    icon:
                        context.knobs.boolean(
                          label: 'Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    imageAsset:
                        context.knobs.boolean(
                          label: 'Image Asset Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Image Asset',
                            initialValue: 'Sample Image Asset',
                          )
                        : null,
                    svgAsset:
                        context.knobs.boolean(
                          label: 'Svg Asset Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Svg Asset',
                            initialValue: 'Sample Svg Asset',
                          )
                        : null,
                    imageUrl:
                        context.knobs.boolean(
                          label: 'Image Url Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Image Url',
                            initialValue: 'Sample Image Url',
                          )
                        : null,
                    iconPosition: context.knobs
                        .options<fx_itbutton.IconPosition>(
                          label: 'Icon Position',
                          options: const [
                            Option(
                              label: 'left',
                              value: fx_itbutton.IconPosition.left,
                            ),
                            Option(
                              label: 'right',
                              value: fx_itbutton.IconPosition.right,
                            ),
                          ],
                          initial: fx_itbutton.IconPosition.left,
                        ),
                    textColor: context.knobs.options<Color>(
                      label: 'Text Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    fontSize: context.knobs.double.slider(
                      label: 'Font Size',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    fontWeight: context.knobs.options<FontWeight>(
                      label: 'Font Weight',
                      options: const [
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: FontWeight.w600,
                    ),
                    fontStyle: context.knobs.options<FontStyle>(
                      label: 'Font Style',
                      options: const [
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: FontStyle.normal,
                    ),
                    textDecoration: context.knobs.options<TextDecoration>(
                      label: 'Text Decoration',
                      options: const [
                        Option(label: 'None', value: TextDecoration.none),
                        Option(
                          label: 'Underline',
                          value: TextDecoration.underline,
                        ),
                        Option(
                          label: 'LineThrough',
                          value: TextDecoration.lineThrough,
                        ),
                      ],
                      initial: TextDecoration.none,
                    ),
                    letterSpacing: context.knobs.double.slider(
                      label: 'Letter Spacing',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    wordSpacing: context.knobs.double.slider(
                      label: 'Word Spacing',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    textHeight:
                        context.knobs.boolean(
                          label: 'Text Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Text Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    horizontalPadding: context.knobs.double.slider(
                      label: 'Horizontal Padding',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    verticalPadding: context.knobs.double.slider(
                      label: 'Vertical Padding',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    iconSize: context.knobs.double.slider(
                      label: 'Icon Size',
                      initialValue: 20.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    iconTextSpacing: context.knobs.double.slider(
                      label: 'Icon Text Spacing',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    isDisabled: context.knobs.boolean(
                      label: 'Is Disabled',
                      initialValue: false,
                    ),
                    isLoading: context.knobs.boolean(
                      label: 'Is Loading',
                      initialValue: false,
                    ),
                    loadingWidget:
                        context.knobs.boolean(
                          label: 'Loading Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    animationDuration: context.knobs.options<Duration>(
                      label: 'Animation Duration',
                      options: const [
                        Option(
                          label: '100 ms',
                          value: Duration(milliseconds: 100),
                        ),
                        Option(
                          label: '200 ms',
                          value: Duration(milliseconds: 200),
                        ),
                        Option(
                          label: '400 ms',
                          value: Duration(milliseconds: 400),
                        ),
                      ],
                      initial: Duration(milliseconds: 200),
                    ),
                    enablePressAnimation: context.knobs.boolean(
                      label: 'Enable Press Animation',
                      initialValue: true,
                    ),
                    pressScale: context.knobs.double.slider(
                      label: 'Press Scale',
                      initialValue: 0.95,
                      min: 0.0,
                      max: 100.0,
                    ),
                    enableRipple: context.knobs.boolean(
                      label: 'Enable Ripple',
                      initialValue: true,
                    ),
                    rippleColor: context.knobs.options<Color?>(
                      label: 'Ripple Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    isFullWidth: context.knobs.boolean(
                      label: 'Is Full Width',
                      initialValue: false,
                    ),
                    customShape:
                        context.knobs.boolean(
                          label: 'Custom Shape Enabled',
                          initialValue: false,
                        )
                        ? RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxITWidget',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxITWidget(
                    mode: context.knobs.options<FxITMode>(
                      label: 'Mode',
                      options: const [
                        Option(label: 'list', value: FxITMode.list),
                        Option(label: 'note', value: FxITMode.note),
                      ],
                      initial: FxITMode.list,
                    ),
                    listItems: const [
                      FxITItem(text: 'Checklist item 1'),
                      FxITItem(text: 'Checklist item 2'),
                    ],
                    noteText:
                        context.knobs.boolean(
                          label: 'Note Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Note Text',
                            initialValue: 'Sample Note Text',
                          )
                        : null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    margin:
                        context.knobs.boolean(
                          label: 'Margin Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Margin » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Margin » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Margin » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Margin » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    shadowColor: context.knobs.options<Color?>(
                      label: 'Shadow Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    shadowBlurRadius:
                        context.knobs.boolean(
                          label: 'Shadow Blur Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Shadow Blur Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    shadowOffset:
                        context.knobs.boolean(
                          label: 'Shadow Offset Enabled',
                          initialValue: false,
                        )
                        ? Offset(
                            context.knobs.double.slider(
                              label: 'Shadow Offset » X',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            context.knobs.double.slider(
                              label: 'Shadow Offset » Y',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    elevation:
                        context.knobs.boolean(
                          label: 'Elevation Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Elevation',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    listIconColor: context.knobs.options<Color?>(
                      label: 'List Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    listIconSize:
                        context.knobs.boolean(
                          label: 'List Icon Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'List Icon Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    listIconType: context.knobs.options<FxITIconType>(
                      label: 'List Icon Type',
                      options: const [
                        Option(
                          label: 'checkCircle',
                          value: FxITIconType.checkCircle,
                        ),
                        Option(label: 'check', value: FxITIconType.check),
                        Option(label: 'info', value: FxITIconType.info),
                        Option(label: 'warning', value: FxITIconType.warning),
                        Option(label: 'error', value: FxITIconType.error),
                        Option(label: 'bullet', value: FxITIconType.bullet),
                        Option(label: 'arrow', value: FxITIconType.arrow),
                        Option(label: 'star', value: FxITIconType.star),
                      ],
                      initial: FxITIconType.checkCircle,
                    ),
                    customListIcon:
                        context.knobs.boolean(
                          label: 'Custom List Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    itemSpacing:
                        context.knobs.boolean(
                          label: 'Item Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Item Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    noteTextStyle:
                        context.knobs.boolean(
                          label: 'Note Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Note Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Note Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Note Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Note Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Note Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Note Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Note Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Note Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    iconAlignment: context.knobs.options<FxITIconAlignment>(
                      label: 'Icon Alignment',
                      options: const [
                        Option(label: 'top', value: FxITIconAlignment.top),
                        Option(
                          label: 'center',
                          value: FxITIconAlignment.center,
                        ),
                      ],
                      initial: FxITIconAlignment.top,
                    ),
                    textAlignment: context.knobs.options<TextAlign?>(
                      label: 'Text Alignment',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Start', value: TextAlign.start),
                        Option(label: 'Center', value: TextAlign.center),
                        Option(label: 'End', value: TextAlign.end),
                      ],
                      initial: null,
                    ),
                    crossAxisAlignment: context.knobs
                        .options<CrossAxisAlignment?>(
                          label: 'Cross Axis Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: null,
                        ),
                    mainAxisAlignment: context.knobs
                        .options<MainAxisAlignment?>(
                          label: 'Main Axis Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: MainAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: MainAxisAlignment.center,
                            ),
                            Option(
                              label: 'SpaceBetween',
                              value: MainAxisAlignment.spaceBetween,
                            ),
                          ],
                          initial: null,
                        ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxImage',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxImage(
                    url: context.knobs.string(
                      label: 'Url',
                      initialValue: 'Sample Url',
                    ),
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    fit: context.knobs.options<BoxFit>(
                      label: 'Fit',
                      options: const [
                        Option(label: 'Cover', value: BoxFit.cover),
                        Option(label: 'Contain', value: BoxFit.contain),
                        Option(label: 'Fill', value: BoxFit.fill),
                      ],
                      initial: BoxFit.cover,
                    ),
                    color: context.knobs.options<Color?>(
                      label: 'Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    placeholder: const SizedBox.shrink(),
                    errorWidget: const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxMTDropdown',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxMTDropdown(
                    label: context.knobs.string(
                      label: 'Label',
                      initialValue: 'Sample Label',
                    ),
                    value: context.knobs.string(
                      label: 'Value',
                      initialValue: 'Sample Value',
                    ),
                    options: List.generate(
                      context.knobs.double
                          .slider(
                            label: 'Options count',
                            initialValue: 2.0,
                            min: 0.0,
                            max: 100.0,
                          )
                          .round(),
                      (index) => 'Item $index',
                    ),
                    onChanged:
                        context.knobs.boolean(
                          label: 'On Changed Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    dropdownWidth:
                        context.knobs.boolean(
                          label: 'Dropdown Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Dropdown Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    labelTextStyle:
                        context.knobs.boolean(
                          label: 'Label Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Label Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Label Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Label Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Label Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Label Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Label Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Label Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Label Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    valueTextStyle:
                        context.knobs.boolean(
                          label: 'Value Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Value Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Value Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Value Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Value Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Value Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Value Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Value Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Value Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    icon:
                        context.knobs.boolean(
                          label: 'Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    iconData: context.knobs.options<IconData?>(
                      label: 'Icon Data',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    iconSize:
                        context.knobs.boolean(
                          label: 'Icon Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Icon Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    svgAsset:
                        context.knobs.boolean(
                          label: 'Svg Asset Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Svg Asset',
                            initialValue: 'Sample Svg Asset',
                          )
                        : null,
                    imageAsset:
                        context.knobs.boolean(
                          label: 'Image Asset Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Image Asset',
                            initialValue: 'Sample Image Asset',
                          )
                        : null,
                    iconType: context.knobs.options<FxMTDropdownIconType>(
                      label: 'Icon Type',
                      options: const [
                        Option(
                          label: 'chevronDown',
                          value: FxMTDropdownIconType.chevronDown,
                        ),
                        Option(
                          label: 'chevronUp',
                          value: FxMTDropdownIconType.chevronUp,
                        ),
                        Option(
                          label: 'expandMore',
                          value: FxMTDropdownIconType.expandMore,
                        ),
                        Option(
                          label: 'expandLess',
                          value: FxMTDropdownIconType.expandLess,
                        ),
                        Option(
                          label: 'arrowDown',
                          value: FxMTDropdownIconType.arrowDown,
                        ),
                        Option(
                          label: 'arrowUp',
                          value: FxMTDropdownIconType.arrowUp,
                        ),
                      ],
                      initial: FxMTDropdownIconType.chevronDown,
                    ),
                    showIcon: context.knobs.boolean(
                      label: 'Show Icon',
                      initialValue: true,
                    ),
                    dropdownHeight: context.knobs.double.slider(
                      label: 'Dropdown Height',
                      initialValue: 200.0,
                      min: 0.0,
                      max: 400.0,
                    ),
                    dropdownBackgroundColor: context.knobs.options<Color?>(
                      label: 'Dropdown Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dropdownBorderColor: context.knobs.options<Color?>(
                      label: 'Dropdown Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dropdownBorderRadius:
                        context.knobs.boolean(
                          label: 'Dropdown Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Dropdown Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    itemTextStyle:
                        context.knobs.boolean(
                          label: 'Item Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Item Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Item Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Item Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Item Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Item Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Item Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Item Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Item Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    itemHeight: context.knobs.double.slider(
                      label: 'Item Height',
                      initialValue: 48.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    showSearch: context.knobs.boolean(
                      label: 'Show Search',
                      initialValue: false,
                    ),
                    searchHint:
                        context.knobs.boolean(
                          label: 'Search Hint Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Search Hint',
                            initialValue: 'Sample Search Hint',
                          )
                        : null,
                    hintText:
                        context.knobs.boolean(
                          label: 'Hint Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Hint Text',
                            initialValue: 'Sample Hint Text',
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxMultiselectDropDownWidget',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxMultiselectDropDownWidget(
                    dropdownListData: const [
                      'Account 1',
                      'Account 2',
                      'Account 3',
                    ],
                    preFillSelectedData: const [],
                    customContainsCondition:
                        context.knobs.boolean(
                          label: 'Custom Contains Condition Provided',
                          initialValue: false,
                        )
                        ? (_, _1) => throw UnimplementedError()
                        : null,
                    customRemoveWhereCondition:
                        context.knobs.boolean(
                          label: 'Custom Remove Where Condition Provided',
                          initialValue: false,
                        )
                        ? (_, _1) => throw UnimplementedError()
                        : null,
                    validator:
                        context.knobs.boolean(
                          label: 'Validator Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    hintText:
                        context.knobs.boolean(
                          label: 'Hint Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Hint Text',
                            initialValue: 'Sample Hint Text',
                          )
                        : null,
                    hintTextStyle:
                        context.knobs.boolean(
                          label: 'Hint Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Hint Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Hint Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Hint Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Hint Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Hint Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Hint Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Hint Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Hint Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    valueTextStyle:
                        context.knobs.boolean(
                          label: 'Value Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Value Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Value Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Value Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Value Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Value Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Value Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Value Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Value Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    prefixIcon: context.knobs.options<IconData?>(
                      label: 'Prefix Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    capitalizeText: context.knobs.boolean(
                      label: 'Capitalize Text',
                      initialValue: true,
                    ),
                    displayValue:
                        context.knobs.boolean(
                          label: 'Display Value Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    customPrefixIcon:
                        context.knobs.boolean(
                          label: 'Custom Prefix Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    buttonIconColor: context.knobs.options<Color?>(
                      label: 'Button Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    backGroundColor: context.knobs.options<Color?>(
                      label: 'Back Ground Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dropdownHeight: context.knobs.double.slider(
                      label: 'Dropdown Height',
                      initialValue: 200.0,
                      min: 0.0,
                      max: 400.0,
                    ),
                    showSelected: context.knobs.boolean(
                      label: 'Show Selected',
                      initialValue: false,
                    ),
                    selectOnTap:
                        context.knobs.boolean(
                          label: 'Select On Tap Provided',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    onChanged:
                        context.knobs.boolean(
                          label: 'On Changed Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    showAllButton: context.knobs.options<bool?>(
                      label: 'Show All Button',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    icon:
                        context.knobs.boolean(
                          label: 'Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    iconData: context.knobs.options<IconData?>(
                      label: 'Icon Data',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    iconSize:
                        context.knobs.boolean(
                          label: 'Icon Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Icon Size',
                            initialValue: 16.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    iconType: context.knobs.options<FxMTDropdownIconType>(
                      label: 'Icon Type',
                      options: const [
                        Option(
                          label: 'chevronDown',
                          value: FxMTDropdownIconType.chevronDown,
                        ),
                        Option(
                          label: 'chevronUp',
                          value: FxMTDropdownIconType.chevronUp,
                        ),
                        Option(
                          label: 'expandMore',
                          value: FxMTDropdownIconType.expandMore,
                        ),
                        Option(
                          label: 'expandLess',
                          value: FxMTDropdownIconType.expandLess,
                        ),
                        Option(
                          label: 'arrowDown',
                          value: FxMTDropdownIconType.arrowDown,
                        ),
                        Option(
                          label: 'arrowUp',
                          value: FxMTDropdownIconType.arrowUp,
                        ),
                      ],
                      initial: FxMTDropdownIconType.chevronDown,
                    ),
                    showIcon: context.knobs.boolean(
                      label: 'Show Icon',
                      initialValue: true,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxOutlinedButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxOutlinedButton(
                    text: context.knobs.string(
                      label: 'Text',
                      initialValue: 'Sample Text',
                    ),
                    onPressed:
                        context.knobs.boolean(
                          label: 'On Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    prefixIcon:
                        context.knobs.boolean(
                          label: 'Prefix Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    suffixIcon:
                        context.knobs.boolean(
                          label: 'Suffix Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    isDisabled: context.knobs.boolean(
                      label: 'Is Disabled',
                      initialValue: false,
                    ),
                    isLoading: context.knobs.boolean(
                      label: 'Is Loading',
                      initialValue: false,
                    ),
                    theme: null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    isFullWidth: context.knobs.boolean(
                      label: 'Is Full Width',
                      initialValue: false,
                    ),
                    onDisabledPressed:
                        context.knobs.boolean(
                          label: 'On Disabled Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    showCircularLoader: context.knobs.boolean(
                      label: 'Show Circular Loader',
                      initialValue: true,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxOverview',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxOverview(
                    key: null,
                    sections: const [
                      [
                        {'label': 'Label 1', 'value': 'Value 1'},
                        {'label': 'Label 2', 'value': 'Value 2'},
                      ],
                    ],
                    title:
                        context.knobs.boolean(
                          label: 'Title Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Title',
                            initialValue: 'Sample Title',
                          )
                        : null,
                    cardBackgroundColor: context.knobs.options<Color>(
                      label: 'Card Background Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    cardBorderRadius:
                        context.knobs.boolean(
                          label: 'Card Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Card Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    cardPadding:
                        context.knobs.boolean(
                          label: 'Card Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Card Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Card Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Card Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Card Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    cardGap: context.knobs.double.slider(
                      label: 'Card Gap',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    cardShadow: const [],
                    cardBorder: null,
                    labelStyle:
                        context.knobs.boolean(
                          label: 'Label Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Label Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Label Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Label Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Label Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Label Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Label Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Label Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Label Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    valueStyle:
                        context.knobs.boolean(
                          label: 'Value Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Value Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Value Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Value Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Value Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Value Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Value Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Value Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Value Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    dividerColor: context.knobs.options<Color>(
                      label: 'Divider Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    dividerThickness: context.knobs.double.slider(
                      label: 'Divider Thickness',
                      initialValue: 1.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    rowVerticalPadding: context.knobs.double.slider(
                      label: 'Row Vertical Padding',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxPaymentMethodWidget',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxPaymentMethodWidget(
                    title: context.knobs.string(
                      label: 'Title',
                      initialValue: 'Sample Title',
                    ),
                    paymentImages: [const SizedBox.shrink()],
                    titleStyle:
                        context.knobs.boolean(
                          label: 'Title Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Title Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Title Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Title Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Title Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Title Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Title Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Title Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Title Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth: context.knobs.double.slider(
                      label: 'Border Width',
                      initialValue: 1.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    pressedBorderColor: context.knobs.options<Color?>(
                      label: 'Pressed Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    padding: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Padding » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Padding » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Padding » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Padding » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    margin:
                        context.knobs.boolean(
                          label: 'Margin Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Margin » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Margin » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Margin » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Margin » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    onTap:
                        context.knobs.boolean(
                          label: 'On Tap Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    boxShadow: const [],
                    showRightSpacing: context.knobs.boolean(
                      label: 'Show Right Spacing',
                      initialValue: true,
                    ),
                    imageRegionWidth:
                        context.knobs.boolean(
                          label: 'Image Region Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Image Region Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    isResponsive: context.knobs.boolean(
                      label: 'Is Responsive',
                      initialValue: true,
                    ),
                    isSelected: context.knobs.boolean(
                      label: 'Is Selected',
                      initialValue: false,
                    ),
                    onSelectionChanged:
                        context.knobs.boolean(
                          label: 'On Selection Changed Enabled',
                          initialValue: false,
                        )
                        ? (_) {}
                        : null,
                    imageCardHeight:
                        context.knobs.boolean(
                          label: 'Image Card Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Image Card Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    topPadding:
                        context.knobs.boolean(
                          label: 'Top Padding Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Top Padding',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    bottomPadding:
                        context.knobs.boolean(
                          label: 'Bottom Padding Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Bottom Padding',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    leftPadding:
                        context.knobs.boolean(
                          label: 'Left Padding Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Left Padding',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    rightPadding:
                        context.knobs.boolean(
                          label: 'Right Padding Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Right Padding',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    titleImageSpacing:
                        context.knobs.boolean(
                          label: 'Title Image Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Title Image Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxRangeSlider',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxRangeSlider(
                    min: context.knobs.double.slider(
                      label: 'Min',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    max: context.knobs.double.slider(
                      label: 'Max',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    value:
                        context.knobs.boolean(
                          label: 'Value Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Value',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    rangeValues: null,
                    isRange: context.knobs.boolean(
                      label: 'Is Range',
                      initialValue: false,
                    ),
                    onChanged:
                        context.knobs.boolean(
                          label: 'On Changed Enabled',
                          initialValue: false,
                        )
                        ? (_) {}
                        : null,
                    onRangeChanged:
                        context.knobs.boolean(
                          label: 'On Range Changed Enabled',
                          initialValue: false,
                        )
                        ? (_) {}
                        : null,
                    trackColor: context.knobs.options<Color>(
                      label: 'Track Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    thumbFillColor: context.knobs.options<Color>(
                      label: 'Thumb Fill Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    thumbBorderColor: context.knobs.options<Color>(
                      label: 'Thumb Border Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    thumbBorderWidth: context.knobs.double.slider(
                      label: 'Thumb Border Width',
                      initialValue: 2.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    label:
                        context.knobs.boolean(
                          label: 'Label Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Label',
                            initialValue: 'Sample Label',
                          )
                        : null,
                    minLabel:
                        context.knobs.boolean(
                          label: 'Min Label Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Min Label',
                            initialValue: 'Sample Min Label',
                          )
                        : null,
                    maxLabel:
                        context.knobs.boolean(
                          label: 'Max Label Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Max Label',
                            initialValue: 'Sample Max Label',
                          )
                        : null,
                    currencySymbol:
                        context.knobs.boolean(
                          label: 'Currency Symbol Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Currency Symbol',
                            initialValue: '\$',
                          )
                        : null,
                    showInputFields: context.knobs.boolean(
                      label: 'Show Input Fields',
                      initialValue: true,
                    ),
                    showTooltip: context.knobs.boolean(
                      label: 'Show Tooltip',
                      initialValue: false,
                    ),
                    showTooltipArrow: context.knobs.boolean(
                      label: 'Show Tooltip Arrow',
                      initialValue: true,
                    ),
                    tooltipBackgroundColor: context.knobs.options<Color?>(
                      label: 'Tooltip Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    tooltipTextColor: context.knobs.options<Color?>(
                      label: 'Tooltip Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    tooltipFontSize:
                        context.knobs.boolean(
                          label: 'Tooltip Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Tooltip Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    tooltipPadding:
                        context.knobs.boolean(
                          label: 'Tooltip Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Tooltip Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Tooltip Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Tooltip Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Tooltip Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    tooltipBorderRadius:
                        context.knobs.boolean(
                          label: 'Tooltip Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Tooltip Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxSimpleTabBar',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxSimpleTabBar(
                    tabs: List.generate(
                      context.knobs.double
                          .slider(
                            label: 'Tabs count',
                            initialValue: 2.0,
                            min: 0.0,
                            max: 100.0,
                          )
                          .round(),
                      (index) => 'Item $index',
                    ),
                    selectedIndex: context.knobs.double
                        .slider(
                          label: 'Selected Index',
                          initialValue: 0.toDouble(),
                          min: 0.0,
                          max: 100.0,
                        )
                        .round(),
                    onTabSelected:
                        context.knobs.boolean(
                          label: 'On Tab Selected Enabled',
                          initialValue: false,
                        )
                        ? (_) {}
                        : null,
                    selectedFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Selected Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    unselectedFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Unselected Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    selectedFontStyle: context.knobs.options<FontStyle?>(
                      label: 'Selected Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    unselectedFontStyle: context.knobs.options<FontStyle?>(
                      label: 'Unselected Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    selectedFontSize:
                        context.knobs.boolean(
                          label: 'Selected Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Selected Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    unselectedFontSize:
                        context.knobs.boolean(
                          label: 'Unselected Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Unselected Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    selectedLetterSpacing:
                        context.knobs.boolean(
                          label: 'Selected Letter Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Selected Letter Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    unselectedLetterSpacing:
                        context.knobs.boolean(
                          label: 'Unselected Letter Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Unselected Letter Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    selectedTextDecoration: context.knobs
                        .options<TextDecoration?>(
                          label: 'Selected Text Decoration',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(label: 'None', value: TextDecoration.none),
                            Option(
                              label: 'Underline',
                              value: TextDecoration.underline,
                            ),
                            Option(
                              label: 'LineThrough',
                              value: TextDecoration.lineThrough,
                            ),
                          ],
                          initial: null,
                        ),
                    unselectedTextDecoration: context.knobs
                        .options<TextDecoration?>(
                          label: 'Unselected Text Decoration',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(label: 'None', value: TextDecoration.none),
                            Option(
                              label: 'Underline',
                              value: TextDecoration.underline,
                            ),
                            Option(
                              label: 'LineThrough',
                              value: TextDecoration.lineThrough,
                            ),
                          ],
                          initial: null,
                        ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxStatusPill',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxStatusPill(
                    text: context.knobs.string(
                      label: 'Text',
                      initialValue: 'Sample Text',
                    ),
                    status: context.knobs.options<FxStatusType>(
                      label: 'Status',
                      options: const [
                        Option(label: 'success', value: FxStatusType.success),
                        Option(label: 'warning', value: FxStatusType.warning),
                        Option(label: 'error', value: FxStatusType.error),
                        Option(label: 'info', value: FxStatusType.info),
                        Option(label: 'neutral', value: FxStatusType.neutral),
                      ],
                      initial: FxStatusType.success,
                    ),
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxStrategyInfo',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxStrategyInfo(
                    followers: context.knobs.string(
                      label: 'Followers',
                      initialValue: 'Sample Followers',
                    ),
                    visibility: context.knobs.string(
                      label: 'Visibility',
                      initialValue: 'Sample Visibility',
                    ),
                    risk: context.knobs.string(
                      label: 'Risk',
                      initialValue: 'Sample Risk',
                    ),
                    publisherName: context.knobs.string(
                      label: 'Publisher Name',
                      initialValue: 'Sample Publisher Name',
                    ),
                    publisherImage:
                        context.knobs.boolean(
                          label: 'Publisher Image Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Publisher Image',
                            initialValue: 'Sample Publisher Image',
                          )
                        : null,
                    publishedOn: context.knobs.string(
                      label: 'Published On',
                      initialValue: 'Sample Published On',
                    ),
                    upfrontFee: context.knobs.string(
                      label: 'Upfront Fee',
                      initialValue: 'Sample Upfront Fee',
                    ),
                    upfrontFeeNote: context.knobs.string(
                      label: 'Upfront Fee Note',
                      initialValue: 'Sample Upfront Fee Note',
                    ),
                    performanceFee: context.knobs.string(
                      label: 'Performance Fee',
                      initialValue: 'Sample Performance Fee',
                    ),
                    performanceFeeNote: context.knobs.string(
                      label: 'Performance Fee Note',
                      initialValue: 'Sample Performance Fee Note',
                    ),
                    managementFee: context.knobs.string(
                      label: 'Management Fee',
                      initialValue: 'Sample Management Fee',
                    ),
                    managementFeeNote: context.knobs.string(
                      label: 'Management Fee Note',
                      initialValue: 'Sample Management Fee Note',
                    ),
                    subscriptionFee: context.knobs.string(
                      label: 'Subscription Fee',
                      initialValue: 'Sample Subscription Fee',
                    ),
                    subscriptionFeeNote: context.knobs.string(
                      label: 'Subscription Fee Note',
                      initialValue: 'Sample Subscription Fee Note',
                    ),
                    feeTooltips:
                        context.knobs.boolean(
                          label: 'Fee Tooltips Enabled',
                          initialValue: false,
                        )
                        ? const {}
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxStrategyInfo',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxStrategyInfo(
                    followers: context.knobs.string(
                      label: 'Followers',
                      initialValue: 'Sample Followers',
                    ),
                    visibility: context.knobs.string(
                      label: 'Visibility',
                      initialValue: 'Sample Visibility',
                    ),
                    risk: context.knobs.string(
                      label: 'Risk',
                      initialValue: 'Sample Risk',
                    ),
                    publisherName: context.knobs.string(
                      label: 'Publisher Name',
                      initialValue: 'Sample Publisher Name',
                    ),
                    publisherImage:
                        context.knobs.boolean(
                          label: 'Publisher Image Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Publisher Image',
                            initialValue: 'Sample Publisher Image',
                          )
                        : null,
                    publishedOn: context.knobs.string(
                      label: 'Published On',
                      initialValue: 'Sample Published On',
                    ),
                    upfrontFee: context.knobs.string(
                      label: 'Upfront Fee',
                      initialValue: 'Sample Upfront Fee',
                    ),
                    upfrontFeeNote: context.knobs.string(
                      label: 'Upfront Fee Note',
                      initialValue: 'Sample Upfront Fee Note',
                    ),
                    performanceFee: context.knobs.string(
                      label: 'Performance Fee',
                      initialValue: 'Sample Performance Fee',
                    ),
                    performanceFeeNote: context.knobs.string(
                      label: 'Performance Fee Note',
                      initialValue: 'Sample Performance Fee Note',
                    ),
                    managementFee: context.knobs.string(
                      label: 'Management Fee',
                      initialValue: 'Sample Management Fee',
                    ),
                    managementFeeNote: context.knobs.string(
                      label: 'Management Fee Note',
                      initialValue: 'Sample Management Fee Note',
                    ),
                    subscriptionFee: context.knobs.string(
                      label: 'Subscription Fee',
                      initialValue: 'Sample Subscription Fee',
                    ),
                    subscriptionFeeNote: context.knobs.string(
                      label: 'Subscription Fee Note',
                      initialValue: 'Sample Subscription Fee Note',
                    ),
                    feeTooltips:
                        context.knobs.boolean(
                          label: 'Fee Tooltips Enabled',
                          initialValue: false,
                        )
                        ? const {}
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxSummaryTile',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxSummaryTile(
                    heading: context.knobs.string(
                      label: 'Heading',
                      initialValue: 'Sample Heading',
                    ),
                    subheading: context.knobs.string(
                      label: 'Subheading',
                      initialValue: 'Sample Subheading',
                    ),
                    theme: null,
                    onTap:
                        context.knobs.boolean(
                          label: 'On Tap Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    width:
                        context.knobs.boolean(
                          label: 'Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    height:
                        context.knobs.boolean(
                          label: 'Height Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Height',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    isClickable: context.knobs.boolean(
                      label: 'Is Clickable',
                      initialValue: false,
                    ),
                    showRightSpacing: context.knobs.boolean(
                      label: 'Show Right Spacing',
                      initialValue: true,
                    ),
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    child:
                        context.knobs.boolean(
                          label: 'Child Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxTCWidget',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxTCWidget(
                    textSegments: const [
                      FxTextSegment(text: 'I agree', isClickable: true),
                      FxTextSegment(text: 'Privacy Policy'),
                    ],
                    showCheckbox: context.knobs.boolean(
                      label: 'Show Checkbox',
                      initialValue: true,
                    ),
                    value: context.knobs.options<bool?>(
                      label: 'Value',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    onChanged:
                        context.knobs.boolean(
                          label: 'On Changed Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    onTextSegmentTap:
                        context.knobs.boolean(
                          label: 'On Text Segment Tap Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    checkboxSize: context.knobs.double.slider(
                      label: 'Checkbox Size',
                      initialValue: 20.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    checkboxEnabledColor: context.knobs.options<Color?>(
                      label: 'Checkbox Enabled Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    checkboxDisabledColor: context.knobs.options<Color?>(
                      label: 'Checkbox Disabled Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    checkboxBorderColor: context.knobs.options<Color?>(
                      label: 'Checkbox Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    checkboxBorderWidth:
                        context.knobs.boolean(
                          label: 'Checkbox Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Checkbox Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    checkboxBorderRadius:
                        context.knobs.boolean(
                          label: 'Checkbox Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Checkbox Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    tickColor: context.knobs.options<Color?>(
                      label: 'Tick Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    spacing: context.knobs.double.slider(
                      label: 'Spacing',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    underlineTextStyle:
                        context.knobs.boolean(
                          label: 'Underline Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Underline Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Underline Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Underline Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Underline Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Underline Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Underline Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Underline Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Underline Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    underlineColor: context.knobs.options<Color?>(
                      label: 'Underline Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    underlineThickness: context.knobs.double.slider(
                      label: 'Underline Thickness',
                      initialValue: 1.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    underlineStyle: context.knobs.options<TextDecorationStyle>(
                      label: 'Underline Style',
                      options: const [
                        Option(
                          label: 'Solid',
                          value: TextDecorationStyle.solid,
                        ),
                        Option(
                          label: 'Double',
                          value: TextDecorationStyle.double,
                        ),
                        Option(
                          label: 'Dotted',
                          value: TextDecorationStyle.dotted,
                        ),
                        Option(
                          label: 'Dashed',
                          value: TextDecorationStyle.dashed,
                        ),
                        Option(label: 'Wavy', value: TextDecorationStyle.wavy),
                      ],
                      initial: TextDecorationStyle.solid,
                    ),
                    mainAxisAlignment: context.knobs.options<MainAxisAlignment>(
                      label: 'Main Axis Alignment',
                      options: const [
                        Option(label: 'Start', value: MainAxisAlignment.start),
                        Option(
                          label: 'Center',
                          value: MainAxisAlignment.center,
                        ),
                        Option(
                          label: 'SpaceBetween',
                          value: MainAxisAlignment.spaceBetween,
                        ),
                      ],
                      initial: MainAxisAlignment.start,
                    ),
                    crossAxisAlignment: context.knobs
                        .options<CrossAxisAlignment>(
                          label: 'Cross Axis Alignment',
                          options: const [
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: CrossAxisAlignment.start,
                        ),
                    checkboxAlignment: context.knobs.options<CheckboxAlignment>(
                      label: 'Checkbox Alignment',
                      options: const [
                        Option(label: 'start', value: CheckboxAlignment.start),
                        Option(
                          label: 'center',
                          value: CheckboxAlignment.center,
                        ),
                        Option(label: 'end', value: CheckboxAlignment.end),
                      ],
                      initial: CheckboxAlignment.start,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxTabBar',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxTabBar(
                    tabs: List.generate(
                      context.knobs.double
                          .slider(
                            label: 'Tabs count',
                            initialValue: 2.0,
                            min: 0.0,
                            max: 100.0,
                          )
                          .round(),
                      (index) => 'Item $index',
                    ),
                    selectedIndex: context.knobs.double
                        .slider(
                          label: 'Selected Index',
                          initialValue: 0.toDouble(),
                          min: 0.0,
                          max: 100.0,
                        )
                        .round(),
                    onTabSelected:
                        context.knobs.boolean(
                          label: 'On Tab Selected Enabled',
                          initialValue: false,
                        )
                        ? (_) {}
                        : null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedTabColor: context.knobs.options<Color?>(
                      label: 'Selected Tab Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedTextColor: context.knobs.options<Color?>(
                      label: 'Selected Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    unselectedTextColor: context.knobs.options<Color?>(
                      label: 'Unselected Text Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Selected Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    unselectedFontWeight: context.knobs.options<FontWeight?>(
                      label: 'Unselected Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    selectedFontStyle: context.knobs.options<FontStyle?>(
                      label: 'Selected Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    unselectedFontStyle: context.knobs.options<FontStyle?>(
                      label: 'Unselected Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    selectedFontSize:
                        context.knobs.boolean(
                          label: 'Selected Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Selected Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    unselectedFontSize:
                        context.knobs.boolean(
                          label: 'Unselected Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Unselected Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    selectedLetterSpacing:
                        context.knobs.boolean(
                          label: 'Selected Letter Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Selected Letter Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    unselectedLetterSpacing:
                        context.knobs.boolean(
                          label: 'Unselected Letter Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Unselected Letter Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    selectedTextDecoration: context.knobs
                        .options<TextDecoration?>(
                          label: 'Selected Text Decoration',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(label: 'None', value: TextDecoration.none),
                            Option(
                              label: 'Underline',
                              value: TextDecoration.underline,
                            ),
                            Option(
                              label: 'LineThrough',
                              value: TextDecoration.lineThrough,
                            ),
                          ],
                          initial: null,
                        ),
                    unselectedTextDecoration: context.knobs
                        .options<TextDecoration?>(
                          label: 'Unselected Text Decoration',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(label: 'None', value: TextDecoration.none),
                            Option(
                              label: 'Underline',
                              value: TextDecoration.underline,
                            ),
                            Option(
                              label: 'LineThrough',
                              value: TextDecoration.lineThrough,
                            ),
                          ],
                          initial: null,
                        ),
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 12.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    tabBorderRadius: context.knobs.double.slider(
                      label: 'Tab Border Radius',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    padding: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Padding » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Padding » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Padding » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Padding » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    tabSpacing: context.knobs.double.slider(
                      label: 'Tab Spacing',
                      initialValue: 4.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    height: context.knobs.double.slider(
                      label: 'Height',
                      initialValue: 48.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    isEqualWidth: context.knobs.boolean(
                      label: 'Is Equal Width',
                      initialValue: true,
                    ),
                    tabBuilder:
                        context.knobs.boolean(
                          label: 'Tab Builder Provided',
                          initialValue: false,
                        )
                        ? (_, _1, _2) => throw UnimplementedError()
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxTextField',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxTextField(
                    customSuffixIconConstraints:
                        context.knobs.boolean(
                          label: 'Custom Suffix Icon Constraints Enabled',
                          initialValue: false,
                        )
                        ? const BoxConstraints()
                        : null,
                    isEnabled: context.knobs.boolean(
                      label: 'Is Enabled',
                      initialValue: true,
                    ),
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    controller: null,
                    labelStyle:
                        context.knobs.boolean(
                          label: 'Label Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Label Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Label Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Label Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Label Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Label Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Label Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Label Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Label Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    filledColor: context.knobs.options<Color?>(
                      label: 'Filled Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    maxCharacter:
                        context.knobs.boolean(
                          label: 'Max Character Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Max Character',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    hint:
                        context.knobs.boolean(
                          label: 'Hint Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Hint',
                            initialValue: 'Sample Hint',
                          )
                        : null,
                    label:
                        context.knobs.boolean(
                          label: 'Label Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Label',
                            initialValue: 'Sample Label',
                          )
                        : null,
                    minLine:
                        context.knobs.boolean(
                          label: 'Min Line Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Min Line',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    textInputAction: null,
                    prefixIcon: context.knobs.options<IconData?>(
                      label: 'Prefix Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    maxLine:
                        context.knobs.boolean(
                          label: 'Max Line Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Max Line',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    valueTextStyle:
                        context.knobs.boolean(
                          label: 'Value Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Value Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Value Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Value Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Value Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Value Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Value Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Value Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Value Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    keyboardType: null,
                    error:
                        context.knobs.boolean(
                          label: 'Error Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Error',
                            initialValue: 'Sample Error',
                          )
                        : null,
                    onChanged:
                        context.knobs.boolean(
                          label: 'On Changed Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    onEditingComplete:
                        context.knobs.boolean(
                          label: 'On Editing Complete Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    suffixIcon: context.knobs.options<IconData?>(
                      label: 'Suffix Icon',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: null,
                    ),
                    customSuffixIcon:
                        context.knobs.boolean(
                          label: 'Custom Suffix Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    hintTextStyle:
                        context.knobs.boolean(
                          label: 'Hint Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Hint Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Hint Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Hint Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Hint Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Hint Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Hint Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Hint Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Hint Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    showCounter: context.knobs.options<bool?>(
                      label: 'Show Counter',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    validator:
                        context.knobs.boolean(
                          label: 'Validator Provided',
                          initialValue: false,
                        )
                        ? (_) => throw UnimplementedError()
                        : null,
                    autoFocus: context.knobs.boolean(
                      label: 'Auto Focus',
                      initialValue: false,
                    ),
                    onTap:
                        context.knobs.boolean(
                          label: 'On Tap Provided',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    customPrefixIcon:
                        context.knobs.boolean(
                          label: 'Custom Prefix Icon Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    leadingSpaceForTextAllowed: context.knobs.boolean(
                      label: 'Leading Space For Text Allowed',
                      initialValue: false,
                    ),
                    readOnly: context.knobs.boolean(
                      label: 'Read Only',
                      initialValue: false,
                    ),
                    initialValue:
                        context.knobs.boolean(
                          label: 'Initial Value Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Initial Value',
                            initialValue: 'Sample Initial Value',
                          )
                        : null,
                    focusNode: null,
                    showCursor: context.knobs.boolean(
                      label: 'Show Cursor',
                      initialValue: true,
                    ),
                    inputValidator: const [],
                    autovalidateMode: context.knobs.options<AutovalidateMode>(
                      label: 'Autovalidate Mode',
                      options: const [
                        Option(
                          label: 'Disabled',
                          value: AutovalidateMode.disabled,
                        ),
                        Option(
                          label: 'OnUserInteraction',
                          value: AutovalidateMode.onUserInteraction,
                        ),
                        Option(label: 'Always', value: AutovalidateMode.always),
                      ],
                      initial: AutovalidateMode.disabled,
                    ),
                    prefixText:
                        context.knobs.boolean(
                          label: 'Prefix Text Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Prefix Text',
                            initialValue: 'Sample Prefix Text',
                          )
                        : null,
                    focusedBorderColor: context.knobs.options<Color?>(
                      label: 'Focused Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    focusedBorderWidth:
                        context.knobs.boolean(
                          label: 'Focused Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Focused Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    isMandatory: context.knobs.boolean(
                      label: 'Is Mandatory',
                      initialValue: false,
                    ),
                    isSuffixIcon: context.knobs.boolean(
                      label: 'Is Suffix Icon',
                      initialValue: false,
                    ),
                    enableInteractiveSelection: context.knobs.boolean(
                      label: 'Enable Interactive Selection',
                      initialValue: true,
                    ),
                    customPrefixIconConstraints:
                        context.knobs.boolean(
                          label: 'Custom Prefix Icon Constraints Enabled',
                          initialValue: false,
                        )
                        ? const BoxConstraints()
                        : null,
                    prefix:
                        context.knobs.boolean(
                          label: 'Prefix Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    contentPadding:
                        context.knobs.boolean(
                          label: 'Content Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Content Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Content Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Content Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Content Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    themeBorder: null,
                    cursorColor: context.knobs.options<Color?>(
                      label: 'Cursor Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    isOptional: context.knobs.boolean(
                      label: 'Is Optional',
                      initialValue: false,
                    ),
                    themeBorderColor: context.knobs.options<Color?>(
                      label: 'Theme Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    themeBorderWidth:
                        context.knobs.boolean(
                          label: 'Theme Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Theme Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxToggle',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxToggle(
                    value: context.knobs.boolean(
                      label: 'Value',
                      initialValue: true,
                    ),
                    onChanged: (_) {},
                    width: context.knobs.double.slider(
                      label: 'Width',
                      initialValue: 52.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    height: context.knobs.double.slider(
                      label: 'Height',
                      initialValue: 28.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    padding: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Padding » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Padding » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Padding » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Padding » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    duration: context.knobs.options<Duration>(
                      label: 'Duration',
                      options: const [
                        Option(
                          label: '100 ms',
                          value: Duration(milliseconds: 100),
                        ),
                        Option(
                          label: '200 ms',
                          value: Duration(milliseconds: 200),
                        ),
                        Option(
                          label: '400 ms',
                          value: Duration(milliseconds: 400),
                        ),
                      ],
                      initial: Duration(milliseconds: 200),
                    ),
                    curve: Curves.easeInOut,
                    trackColorOff: context.knobs.options<Color>(
                      label: 'Track Color Off',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    trackColorOn: context.knobs.options<Color>(
                      label: 'Track Color On',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    thumbColorOff: context.knobs.options<Color>(
                      label: 'Thumb Color Off',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    thumbColorOn: context.knobs.options<Color>(
                      label: 'Thumb Color On',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    shadow: const [],
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxTooltip',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxTooltip(
                    message: context.knobs.string(
                      label: 'Message',
                      initialValue: 'Sample Message',
                    ),
                    showDuration: context.knobs.options<Duration>(
                      label: 'Show Duration',
                      options: const [
                        Option(
                          label: '100 ms',
                          value: Duration(milliseconds: 100),
                        ),
                        Option(
                          label: '200 ms',
                          value: Duration(milliseconds: 200),
                        ),
                        Option(
                          label: '400 ms',
                          value: Duration(milliseconds: 400),
                        ),
                      ],
                      initial: Duration(milliseconds: 200),
                    ),
                    waitDuration: context.knobs.options<Duration>(
                      label: 'Wait Duration',
                      options: const [
                        Option(
                          label: '100 ms',
                          value: Duration(milliseconds: 100),
                        ),
                        Option(
                          label: '200 ms',
                          value: Duration(milliseconds: 200),
                        ),
                        Option(
                          label: '400 ms',
                          value: Duration(milliseconds: 400),
                        ),
                      ],
                      initial: Duration(milliseconds: 200),
                    ),
                    animationDuration: context.knobs.options<Duration>(
                      label: 'Animation Duration',
                      options: const [
                        Option(
                          label: '100 ms',
                          value: Duration(milliseconds: 100),
                        ),
                        Option(
                          label: '200 ms',
                          value: Duration(milliseconds: 200),
                        ),
                        Option(
                          label: '400 ms',
                          value: Duration(milliseconds: 400),
                        ),
                      ],
                      initial: Duration(milliseconds: 200),
                    ),
                    dismissOnTap: context.knobs.boolean(
                      label: 'Dismiss On Tap',
                      initialValue: true,
                    ),
                    direction: context.knobs.options<TooltipDirection>(
                      label: 'Direction',
                      options: const [
                        Option(label: 'up', value: TooltipDirection.up),
                        Option(label: 'down', value: TooltipDirection.down),
                        Option(label: 'left', value: TooltipDirection.left),
                        Option(label: 'right', value: TooltipDirection.right),
                      ],
                      initial: TooltipDirection.up,
                    ),
                    offset: context.knobs.double.slider(
                      label: 'Offset',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    margin: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Margin » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Margin » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Margin » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Margin » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    backgroundColor: context.knobs.options<Color>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    shape: context.knobs.options<TooltipShape>(
                      label: 'Shape',
                      options: const [
                        Option(
                          label: 'rectangle',
                          value: TooltipShape.rectangle,
                        ),
                        Option(label: 'rounded', value: TooltipShape.rounded),
                        Option(label: 'stadium', value: TooltipShape.stadium),
                      ],
                      initial: TooltipShape.rectangle,
                    ),
                    borderRadius: context.knobs.double.slider(
                      label: 'Border Radius',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    border: null,
                    boxShadow: const [],
                    padding: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Padding » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Padding » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Padding » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Padding » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    maxWidth: context.knobs.double.slider(
                      label: 'Max Width',
                      initialValue: 300.0,
                      min: 0.0,
                      max: 600.0,
                    ),
                    gradient:
                        context.knobs.boolean(
                          label: 'Gradient Enabled',
                          initialValue: false,
                        )
                        ? const LinearGradient(
                            colors: [Colors.blue, Colors.purple],
                          )
                        : null,
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    textAlign: context.knobs.options<TextAlign>(
                      label: 'Text Align',
                      options: const [
                        Option(label: 'Start', value: TextAlign.start),
                        Option(label: 'Center', value: TextAlign.center),
                        Option(label: 'End', value: TextAlign.end),
                      ],
                      initial: TextAlign.start,
                    ),
                    maxLines:
                        context.knobs.boolean(
                          label: 'Max Lines Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Max Lines',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    showArrow: context.knobs.boolean(
                      label: 'Show Arrow',
                      initialValue: true,
                    ),
                    arrowWidth: context.knobs.double.slider(
                      label: 'Arrow Width',
                      initialValue: 14.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    arrowHeight: context.knobs.double.slider(
                      label: 'Arrow Height',
                      initialValue: 7.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    arrowTipRadius: context.knobs.double.slider(
                      label: 'Arrow Tip Radius',
                      initialValue: 2.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    child: const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'FxUTButton',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => FxUTButton(
                    label: context.knobs.string(
                      label: 'Label',
                      initialValue: 'Sample Label',
                    ),
                    onPressed:
                        context.knobs.boolean(
                          label: 'On Pressed Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    textStyle:
                        context.knobs.boolean(
                          label: 'Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    fontWeight: context.knobs.options<FontWeight?>(
                      label: 'Font Weight',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: null,
                    ),
                    fontStyle: context.knobs.options<FontStyle?>(
                      label: 'Font Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Normal', value: FontStyle.normal),
                        Option(label: 'Italic', value: FontStyle.italic),
                      ],
                      initial: null,
                    ),
                    fontColor: context.knobs.options<Color?>(
                      label: 'Font Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    fontSize:
                        context.knobs.boolean(
                          label: 'Font Size Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Font Size',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    underlineColor: context.knobs.options<Color?>(
                      label: 'Underline Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    underlineThickness:
                        context.knobs.boolean(
                          label: 'Underline Thickness Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Underline Thickness',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    underlineStyle: context.knobs.options<TextDecorationStyle?>(
                      label: 'Underline Style',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(
                          label: 'Solid',
                          value: TextDecorationStyle.solid,
                        ),
                        Option(
                          label: 'Double',
                          value: TextDecorationStyle.double,
                        ),
                        Option(
                          label: 'Dotted',
                          value: TextDecorationStyle.dotted,
                        ),
                        Option(
                          label: 'Dashed',
                          value: TextDecorationStyle.dashed,
                        ),
                        Option(label: 'Wavy', value: TextDecorationStyle.wavy),
                      ],
                      initial: null,
                    ),
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    alignment: context.knobs.options<Alignment?>(
                      label: 'Alignment',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Center', value: Alignment.center),
                        Option(label: 'TopLeft', value: Alignment.topLeft),
                        Option(
                          label: 'BottomRight',
                          value: Alignment.bottomRight,
                        ),
                      ],
                      initial: null,
                    ),
                    showUnderline: context.knobs.boolean(
                      label: 'Show Underline',
                      initialValue: true,
                    ),
                    disabled: context.knobs.boolean(
                      label: 'Disabled',
                      initialValue: false,
                    ),
                    onLongPress:
                        context.knobs.boolean(
                          label: 'On Long Press Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'MetricItem',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => MetricItem(
                    label: context.knobs.string(
                      label: 'Label',
                      initialValue: 'Sample Label',
                    ),
                    value: context.knobs.string(
                      label: 'Value',
                      initialValue: 'Sample Value',
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'PaddingWrapper',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => PaddingWrapper(
                    left:
                        context.knobs.boolean(
                          label: 'Left Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Left',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    right:
                        context.knobs.boolean(
                          label: 'Right Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Right',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    top:
                        context.knobs.boolean(
                          label: 'Top Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Top',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    bottom:
                        context.knobs.boolean(
                          label: 'Bottom Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Bottom',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    hPadding:
                        context.knobs.boolean(
                          label: 'H Padding Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'H Padding',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    vPadding:
                        context.knobs.boolean(
                          label: 'V Padding Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'V Padding',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    all:
                        context.knobs.boolean(
                          label: 'All Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'All',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    child: const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'SliverPaddingWrapper',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => CustomScrollView(
                    slivers: [
                      SliverPaddingWrapper(
                        left:
                            context.knobs.boolean(
                              label: 'Left Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'Left',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        right:
                            context.knobs.boolean(
                              label: 'Right Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'Right',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        top:
                            context.knobs.boolean(
                              label: 'Top Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'Top',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        bottom:
                            context.knobs.boolean(
                              label: 'Bottom Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'Bottom',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        hPadding:
                            context.knobs.boolean(
                              label: 'H Padding Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'H Padding',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        vPadding:
                            context.knobs.boolean(
                              label: 'V Padding Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'V Padding',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        all:
                            context.knobs.boolean(
                              label: 'All Enabled',
                              initialValue: false,
                            )
                            ? context.knobs.double.slider(
                                label: 'All',
                                initialValue: 0.0,
                                min: 0.0,
                                max: 100.0,
                              )
                            : null,
                        sliver: const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'StrategyCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => StrategyCard(
                    title: context.knobs.string(
                      label: 'Title',
                      initialValue: 'Sample Title',
                    ),
                    followers: context.knobs.string(
                      label: 'Followers',
                      initialValue: 'Sample Followers',
                    ),
                    visibility: context.knobs.string(
                      label: 'Visibility',
                      initialValue: 'Sample Visibility',
                    ),
                    risk: context.knobs.string(
                      label: 'Risk',
                      initialValue: 'Sample Risk',
                    ),
                    roi: context.knobs.double.slider(
                      label: 'Roi',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    aum: context.knobs.double.slider(
                      label: 'Aum',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    winRate: context.knobs.double.slider(
                      label: 'Win Rate',
                      initialValue: 0.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    graphValues: const [0.0, 1.0],
                    userName: context.knobs.string(
                      label: 'User Name',
                      initialValue: 'Sample User Name',
                    ),
                    userImageUrl:
                        context.knobs.boolean(
                          label: 'User Image Url Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'User Image Url',
                            initialValue: 'Sample User Image Url',
                          )
                        : null,
                    onMore:
                        context.knobs.boolean(
                          label: 'On More Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    onTap:
                        context.knobs.boolean(
                          label: 'On Tap Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'StrategyGraph',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => StrategyGraph(
                    values: const [0.0, 1.0],
                    height: context.knobs.double.slider(
                      label: 'Height',
                      initialValue: 90.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    forcePositiveColor: context.knobs.boolean(
                      label: 'Force Positive Color',
                      initialValue: false,
                    ),
                    positiveColor: context.knobs.options<Color?>(
                      label: 'Positive Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    negativeColor: context.knobs.options<Color?>(
                      label: 'Negative Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'TagChip',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => TagChip(
                    icon: context.knobs.options<IconData>(
                      label: 'Icon',
                      options: const [
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: Icons.check,
                    ),
                    text: context.knobs.string(
                      label: 'Text',
                      initialValue: 'Sample Text',
                    ),
                    bg: context.knobs.options<Color>(
                      label: 'Bg',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    fg: context.knobs.options<Color>(
                      label: 'Fg',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'TextFieldPrefixIconWidget',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => TextFieldPrefixIconWidget(
                    iconData:
                        context.knobs.boolean(
                          label: 'Use Icon Data (not URL)',
                          initialValue: true,
                        )
                        ? Icons.check
                        : null,
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    iconSize: context.knobs.double.slider(
                      label: 'Icon Size',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    bottomPadding: context.knobs.double.slider(
                      label: 'Bottom Padding',
                      initialValue: 4.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    url:
                        context.knobs.boolean(
                          label: 'Use Icon Data (not URL)',
                          initialValue: true,
                        )
                        ? null
                        : 'assets/icons/sample.png',
                    fit: context.knobs.options<BoxFit>(
                      label: 'Fit',
                      options: const [
                        Option(label: 'Cover', value: BoxFit.cover),
                        Option(label: 'Contain', value: BoxFit.contain),
                        Option(label: 'Fill', value: BoxFit.fill),
                      ],
                      initial: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        WidgetbookCategory(
          name: 'Widgets',
          children: [
            WidgetbookComponent(
              name: 'NewsArticleCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => NewsArticleCard(
                    imageUrl: context.knobs.string(
                      label: 'Image Url',
                      initialValue: 'Sample Image Url',
                    ),
                    title: context.knobs.string(
                      label: 'Title',
                      initialValue: 'Sample Title',
                    ),
                    description: context.knobs.string(
                      label: 'Description',
                      initialValue: 'Sample Description',
                    ),
                    date: context.knobs.string(
                      label: 'Date',
                      initialValue: 'Sample Date',
                    ),
                    time: context.knobs.string(
                      label: 'Time',
                      initialValue: 'Sample Time',
                    ),
                    onReadMore:
                        context.knobs.boolean(
                          label: 'On Read More Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    onCardTap:
                        context.knobs.boolean(
                          label: 'On Card Tap Enabled',
                          initialValue: false,
                        )
                        ? () {}
                        : null,
                    descriptionCharacterLimit: context.knobs.double
                        .slider(
                          label: 'Description Character Limit',
                          initialValue: 300.toDouble(),
                          min: 0.0,
                          max: 600.0,
                        )
                        .round(),
                    imageWidth: context.knobs.double.slider(
                      label: 'Image Width',
                      initialValue: 128.0,
                      min: 0.0,
                      max: 256.0,
                    ),
                    imageHeight: context.knobs.double.slider(
                      label: 'Image Height',
                      initialValue: 96.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    imageBorderRadius: context.knobs.double.slider(
                      label: 'Image Border Radius',
                      initialValue: 6.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    cardBorderRadius: context.knobs.double.slider(
                      label: 'Card Border Radius',
                      initialValue: 8.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    cardBackgroundColor: context.knobs.options<Color>(
                      label: 'Card Background Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    shadowColor: context.knobs.options<Color>(
                      label: 'Shadow Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    shadowBlurRadius: context.knobs.double.slider(
                      label: 'Shadow Blur Radius',
                      initialValue: 10.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    shadowOffset: Offset(
                      context.knobs.double.slider(
                        label: 'Shadow Offset » X',
                        initialValue: 0.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      context.knobs.double.slider(
                        label: 'Shadow Offset » Y',
                        initialValue: 0.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    cardPadding: EdgeInsets.only(
                      left: context.knobs.double.slider(
                        label: 'Card Padding » Left',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      top: context.knobs.double.slider(
                        label: 'Card Padding » Top',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      right: context.knobs.double.slider(
                        label: 'Card Padding » Right',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                      bottom: context.knobs.double.slider(
                        label: 'Card Padding » Bottom',
                        initialValue: 16.0,
                        min: 0.0,
                        max: 100.0,
                      ),
                    ),
                    imageContentSpacing: context.knobs.double.slider(
                      label: 'Image Content Spacing',
                      initialValue: 24.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    titleFontSize: context.knobs.double.slider(
                      label: 'Title Font Size',
                      initialValue: 20.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    titleFontWeight: context.knobs.options<FontWeight>(
                      label: 'Title Font Weight',
                      options: const [
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: FontWeight.w600,
                    ),
                    titleColor: context.knobs.options<Color>(
                      label: 'Title Color',
                      options: const [
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: Colors.blue,
                    ),
                    titleLineHeight: context.knobs.double.slider(
                      label: 'Title Line Height',
                      initialValue: 1.3,
                      min: 0.0,
                      max: 100.0,
                    ),
                    titleDescriptionSpacing: context.knobs.double.slider(
                      label: 'Title Description Spacing',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    descriptionFontSize: context.knobs.double.slider(
                      label: 'Description Font Size',
                      initialValue: 14.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    descriptionLineHeight: context.knobs.double.slider(
                      label: 'Description Line Height',
                      initialValue: 1.6,
                      min: 0.0,
                      max: 100.0,
                    ),
                    descriptionColor: context.knobs.options<Color?>(
                      label: 'Description Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dateTimeFontSize: context.knobs.double.slider(
                      label: 'Date Time Font Size',
                      initialValue: 13.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    dateTimeColor: context.knobs.options<Color?>(
                      label: 'Date Time Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    dateTimeIconSize: context.knobs.double.slider(
                      label: 'Date Time Icon Size',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    dateTimeSpacing: context.knobs.double.slider(
                      label: 'Date Time Spacing',
                      initialValue: 6.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    dateTimeGroupSpacing: context.knobs.double.slider(
                      label: 'Date Time Group Spacing',
                      initialValue: 16.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    readMoreText: context.knobs.string(
                      label: 'Read More Text',
                      initialValue: 'read more',
                    ),
                    showLessText: context.knobs.string(
                      label: 'Show Less Text',
                      initialValue: 'show less',
                    ),
                    readMoreColor: context.knobs.options<Color?>(
                      label: 'Read More Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    readMoreFontWeight: context.knobs.options<FontWeight>(
                      label: 'Read More Font Weight',
                      options: const [
                        Option(label: '400', value: FontWeight.w400),
                        Option(label: '500', value: FontWeight.w500),
                        Option(label: '600', value: FontWeight.w600),
                        Option(label: '700', value: FontWeight.w700),
                      ],
                      initial: FontWeight.w600,
                    ),
                    dateIcon: context.knobs.options<IconData>(
                      label: 'Date Icon',
                      options: const [
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: Icons.check,
                    ),
                    timeIcon: context.knobs.options<IconData>(
                      label: 'Time Icon',
                      options: const [
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: Icons.check,
                    ),
                    placeholderIcon: context.knobs.options<IconData>(
                      label: 'Placeholder Icon',
                      options: const [
                        Option(label: 'Check', value: Icons.check),
                        Option(label: 'Close', value: Icons.close),
                        Option(label: 'Info', value: Icons.info),
                        Option(label: 'Warning', value: Icons.warning),
                      ],
                      initial: Icons.check,
                    ),
                    placeholderIconSize: context.knobs.double.slider(
                      label: 'Placeholder Icon Size',
                      initialValue: 40.0,
                      min: 0.0,
                      max: 100.0,
                    ),
                    placeholderIconColor: context.knobs.options<Color?>(
                      label: 'Placeholder Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    imageBackgroundColor: context.knobs.options<Color?>(
                      label: 'Image Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    showLoadingIndicator: context.knobs.boolean(
                      label: 'Show Loading Indicator',
                      initialValue: true,
                    ),
                    loadingIndicatorColor: context.knobs.options<Color?>(
                      label: 'Loading Indicator Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    imageFit: context.knobs.options<BoxFit>(
                      label: 'Image Fit',
                      options: const [
                        Option(label: 'Cover', value: BoxFit.cover),
                        Option(label: 'Contain', value: BoxFit.contain),
                        Option(label: 'Fill', value: BoxFit.fill),
                      ],
                      initial: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'PortfolioSummeryCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => PortfolioSummeryCard(
                    amount: context.knobs.string(
                      label: 'Amount',
                      initialValue: 'Sample Amount',
                    ),
                    currencySymbol: context.knobs.string(
                      label: 'Currency Symbol',
                      initialValue: 'Sample Currency Symbol',
                    ),
                    summeryType: context.knobs.string(
                      label: 'Summery Type',
                      initialValue: 'Sample Summery Type',
                    ),
                    iconUrl:
                        context.knobs.boolean(
                          label: 'Icon Url Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Icon Url',
                            initialValue: 'Sample Icon Url',
                          )
                        : null,
                    percentageChange:
                        context.knobs.boolean(
                          label: 'Percentage Change Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Percentage Change',
                            initialValue: 'Sample Percentage Change',
                          )
                        : null,
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    amountColor: context.knobs.options<Color?>(
                      label: 'Amount Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    iconColor: context.knobs.options<Color?>(
                      label: 'Icon Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    amountTextStyle:
                        context.knobs.boolean(
                          label: 'Amount Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Amount Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Amount Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Amount Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Amount Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Amount Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Amount Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Amount Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Amount Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    percentageTextStyle:
                        context.knobs.boolean(
                          label: 'Percentage Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Percentage Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Percentage Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Percentage Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Percentage Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Percentage Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Percentage Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Percentage Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Percentage Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    summeryTypeTextStyle:
                        context.knobs.boolean(
                          label: 'Summery Type Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Summery Type Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Summery Type Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Summery Type Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Summery Type Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Summery Type Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Summery Type Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Summery Type Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Summery Type Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    padding:
                        context.knobs.boolean(
                          label: 'Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'TradingAccountCard',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => TradingAccountCard(
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    elevation:
                        context.knobs.boolean(
                          label: 'Elevation Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Elevation',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadiusGeometry:
                        context.knobs.boolean(
                          label: 'Border Radius Geometry Enabled',
                          initialValue: false,
                        )
                        ? BorderRadius.circular(
                            context.knobs.double.slider(
                              label: 'Border Radius Geometry',
                              initialValue: 16,
                              min: 0,
                              max: 64,
                            ),
                          )
                        : null,
                    accountTypes: List.generate(
                      context.knobs.double
                          .slider(
                            label: 'Account Types count',
                            initialValue: 2.0,
                            min: 0.0,
                            max: 100.0,
                          )
                          .round(),
                      (index) => 'Item $index',
                    ),
                    details: const [
                      TradingDetail(label: 'Spread', value: '0.2 pips'),
                      TradingDetail(label: 'Commission', value: '\$2.5'),
                    ],
                    dividerSpacing:
                        context.knobs.boolean(
                          label: 'Divider Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Divider Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    dividerThickness:
                        context.knobs.boolean(
                          label: 'Divider Thickness Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Divider Thickness',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    dividerColor: context.knobs.options<Color?>(
                      label: 'Divider Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    labelStyle:
                        context.knobs.boolean(
                          label: 'Label Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Label Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Label Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Label Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Label Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Label Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Label Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Label Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Label Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    valueStyle:
                        context.knobs.boolean(
                          label: 'Value Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Value Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Value Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Value Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Value Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Value Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Value Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Value Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Value Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    accountTypeTextStyle:
                        context.knobs.boolean(
                          label: 'Account Type Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Account Type Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Account Type Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Account Type Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Account Type Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Account Type Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Account Type Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Account Type Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Account Type Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    isDividerVisible: context.knobs.boolean(
                      label: 'Is Divider Visible',
                      initialValue: true,
                    ),
                  ),
                ),
              ],
            ),
            WidgetbookComponent(
              name: 'WalletCardWithBalance',
              useCases: [
                WidgetbookUseCase(
                  name: 'Default',
                  builder: (context) => WalletCardWithBalance(
                    wallet: Wallet(
                      currency: context.knobs.string(
                        label: 'Wallet currency',
                        initialValue: 'USD',
                      ),
                      flag: context.knobs.string(
                        label: 'Wallet flag',
                        initialValue: '🇺🇸',
                      ),
                      balance: context.knobs.double.slider(
                        label: 'Wallet balance',
                        initialValue: 1250.5,
                        min: 0,
                        max: 10000,
                      ),
                      id: context.knobs.string(
                        label: 'Wallet id',
                        initialValue: 'WLT-001',
                      ),
                    ),
                    isSelected: context.knobs.boolean(
                      label: 'Is Selected',
                      initialValue: true,
                    ),
                    onTap: () {},
                    backgroundColor: context.knobs.options<Color?>(
                      label: 'Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedBackgroundColor: context.knobs.options<Color?>(
                      label: 'Selected Background Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderColor: context.knobs.options<Color?>(
                      label: 'Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    selectedBorderColor: context.knobs.options<Color?>(
                      label: 'Selected Border Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    borderWidth:
                        context.knobs.boolean(
                          label: 'Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    selectedBorderWidth:
                        context.knobs.boolean(
                          label: 'Selected Border Width Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Selected Border Width',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    borderRadius:
                        context.knobs.boolean(
                          label: 'Border Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Border Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    contentPadding:
                        context.knobs.boolean(
                          label: 'Content Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Content Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Content Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Content Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Content Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    cardPadding:
                        context.knobs.boolean(
                          label: 'Card Padding Enabled',
                          initialValue: false,
                        )
                        ? EdgeInsets.only(
                            left: context.knobs.double.slider(
                              label: 'Card Padding » Left',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            top: context.knobs.double.slider(
                              label: 'Card Padding » Top',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            right: context.knobs.double.slider(
                              label: 'Card Padding » Right',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            bottom: context.knobs.double.slider(
                              label: 'Card Padding » Bottom',
                              initialValue: 16.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    shadowColor: context.knobs.options<Color?>(
                      label: 'Shadow Color',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Blue', value: Colors.blue),
                        Option(label: 'Red', value: Colors.red),
                        Option(label: 'Green', value: Colors.green),
                        Option(label: 'Grey', value: Colors.grey),
                        Option(label: 'Black', value: Colors.black),
                      ],
                      initial: null,
                    ),
                    shadowBlurRadius:
                        context.knobs.boolean(
                          label: 'Shadow Blur Radius Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Shadow Blur Radius',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    shadowOffset:
                        context.knobs.boolean(
                          label: 'Shadow Offset Enabled',
                          initialValue: false,
                        )
                        ? Offset(
                            context.knobs.double.slider(
                              label: 'Shadow Offset » X',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            context.knobs.double.slider(
                              label: 'Shadow Offset » Y',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    flagTextStyle:
                        context.knobs.boolean(
                          label: 'Flag Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Flag Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Flag Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Flag Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Flag Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Flag Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Flag Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Flag Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Flag Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    currencyTextStyle:
                        context.knobs.boolean(
                          label: 'Currency Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Currency Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Currency Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Currency Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Currency Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Currency Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Currency Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Currency Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Currency Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    balanceTextStyle:
                        context.knobs.boolean(
                          label: 'Balance Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Balance Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Balance Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Balance Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Balance Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Balance Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Balance Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Balance Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Balance Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    balanceLabelTextStyle:
                        context.knobs.boolean(
                          label: 'Balance Label Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Balance Label Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Balance Label Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Balance Label Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Balance Label Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Balance Label Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label:
                                  'Balance Label Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Balance Label Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Balance Label Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    idTextStyle:
                        context.knobs.boolean(
                          label: 'Id Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Id Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Id Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Id Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Id Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Id Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Id Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Id Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Id Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    idLabelTextStyle:
                        context.knobs.boolean(
                          label: 'Id Label Text Style Enabled',
                          initialValue: false,
                        )
                        ? TextStyle(
                            fontSize: context.knobs.double.slider(
                              label: 'Id Label Text Style » Font Size',
                              initialValue: 14.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            fontWeight: context.knobs.options<FontWeight>(
                              label: 'Id Label Text Style » Font Weight',
                              options: const [
                                Option(label: '400', value: FontWeight.w400),
                                Option(label: '500', value: FontWeight.w500),
                                Option(label: '600', value: FontWeight.w600),
                                Option(label: '700', value: FontWeight.w700),
                              ],
                              initial: FontWeight.w600,
                            ),
                            fontStyle: context.knobs.options<FontStyle>(
                              label: 'Id Label Text Style » Font Style',
                              options: const [
                                Option(
                                  label: 'Normal',
                                  value: FontStyle.normal,
                                ),
                                Option(
                                  label: 'Italic',
                                  value: FontStyle.italic,
                                ),
                              ],
                              initial: FontStyle.normal,
                            ),
                            decoration: context.knobs.options<TextDecoration>(
                              label: 'Id Label Text Style » Decoration',
                              options: const [
                                Option(
                                  label: 'None',
                                  value: TextDecoration.none,
                                ),
                                Option(
                                  label: 'Underline',
                                  value: TextDecoration.underline,
                                ),
                                Option(
                                  label: 'LineThrough',
                                  value: TextDecoration.lineThrough,
                                ),
                              ],
                              initial: TextDecoration.none,
                            ),
                            color: context.knobs.options<Color>(
                              label: 'Id Label Text Style » Color',
                              options: const [
                                Option(label: 'Black', value: Colors.black),
                                Option(label: 'White', value: Colors.white),
                                Option(label: 'Blue', value: Colors.blue),
                                Option(label: 'Red', value: Colors.red),
                              ],
                              initial: Colors.black,
                            ),
                            letterSpacing: context.knobs.double.slider(
                              label: 'Id Label Text Style » Letter Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            wordSpacing: context.knobs.double.slider(
                              label: 'Id Label Text Style » Word Spacing',
                              initialValue: 0.0,
                              min: 0.0,
                              max: 100.0,
                            ),
                            height: context.knobs.double.slider(
                              label: 'Id Label Text Style » Line Height',
                              initialValue: 1.2,
                              min: 0.0,
                              max: 100.0,
                            ),
                          )
                        : null,
                    flagCurrencySpacing:
                        context.knobs.boolean(
                          label: 'Flag Currency Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Flag Currency Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    verticalSpacing:
                        context.knobs.boolean(
                          label: 'Vertical Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Vertical Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    horizontalSpacing:
                        context.knobs.boolean(
                          label: 'Horizontal Spacing Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Horizontal Spacing',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                    leftColumnAlignment: context.knobs
                        .options<CrossAxisAlignment?>(
                          label: 'Left Column Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: null,
                        ),
                    mainRowAlignment: context.knobs.options<MainAxisAlignment?>(
                      label: 'Main Row Alignment',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'Start', value: MainAxisAlignment.start),
                        Option(
                          label: 'Center',
                          value: MainAxisAlignment.center,
                        ),
                        Option(
                          label: 'SpaceBetween',
                          value: MainAxisAlignment.spaceBetween,
                        ),
                      ],
                      initial: null,
                    ),
                    mainRowCrossAlignment: context.knobs
                        .options<CrossAxisAlignment?>(
                          label: 'Main Row Cross Alignment',
                          options: const [
                            Option(label: 'Default', value: null),
                            Option(
                              label: 'Start',
                              value: CrossAxisAlignment.start,
                            ),
                            Option(
                              label: 'Center',
                              value: CrossAxisAlignment.center,
                            ),
                            Option(label: 'End', value: CrossAxisAlignment.end),
                          ],
                          initial: null,
                        ),
                    balancePrefix:
                        context.knobs.boolean(
                          label: 'Balance Prefix Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Balance Prefix',
                            initialValue: 'Balance: ',
                          )
                        : null,
                    idPrefix:
                        context.knobs.boolean(
                          label: 'Id Prefix Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.string(
                            label: 'Id Prefix',
                            initialValue: 'ID: ',
                          )
                        : null,
                    balanceDecimalPlaces:
                        context.knobs.boolean(
                          label: 'Balance Decimal Places Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double
                              .slider(
                                label: 'Balance Decimal Places',
                                initialValue: 0.toDouble(),
                                min: 0.0,
                                max: 100.0,
                              )
                              .round()
                        : null,
                    showFlag: context.knobs.options<bool?>(
                      label: 'Show Flag',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    showCurrency: context.knobs.options<bool?>(
                      label: 'Show Currency',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    showBalance: context.knobs.options<bool?>(
                      label: 'Show Balance',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    showId: context.knobs.options<bool?>(
                      label: 'Show Id',
                      options: const [
                        Option(label: 'Default', value: null),
                        Option(label: 'True', value: true),
                        Option(label: 'False', value: false),
                      ],
                      initial: null,
                    ),
                    customFlagWidget:
                        context.knobs.boolean(
                          label: 'Custom Flag Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    customCurrencyWidget:
                        context.knobs.boolean(
                          label: 'Custom Currency Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    customBalanceWidget:
                        context.knobs.boolean(
                          label: 'Custom Balance Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    customIdWidget:
                        context.knobs.boolean(
                          label: 'Custom Id Widget Provided',
                          initialValue: false,
                        )
                        ? const SizedBox.shrink()
                        : null,
                    mobileBreakpoint:
                        context.knobs.boolean(
                          label: 'Mobile Breakpoint Enabled',
                          initialValue: false,
                        )
                        ? context.knobs.double.slider(
                            label: 'Mobile Breakpoint',
                            initialValue: 0.0,
                            min: 0.0,
                            max: 100.0,
                          )
                        : null,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
      addons: const [],
      integrations: const [],
    );
  }
}
