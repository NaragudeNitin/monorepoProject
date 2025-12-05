import 'package:core_app/core_app.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:main_app/main_app.dart';
import 'package:core_app/src/annotations.dart' as an;
import 'package:core_app/core_app.dart' as h;
import 'package:fx_components/fx_components.dart';

@an.Home()
class HomeScreen extends h.HomeBase {
  final HomeController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _showInfo() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: FxText('Home Info • T2', style: FontCore.headingStyle()),
        content: FxText(
            'Refreshed ${widget.controller.getRefreshCount()} times',
            style: FontCore.bodyStyle()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: FxText('OK', style: FontCore.bodyStyle()))
        ],
      ),
    );
  }

  Future<void> _showDetailsBottomSheetIfAvailable() async {
    final details = widget.controller.selectedWalletDetails.value;
    if (details == null) return;
    // Avoid multiple sheets stacking
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.account_balance_wallet_outlined),
                  const SizedBox(width: 8),
                  FxText.subtitle(details.name, style: FontCore.headingStyle()),
                ],
              ),
              const SizedBox(height: 12),
              FxText('Currency: ${details.currency}',
                  style: FontCore.bodyStyle()),
              FxText('Balance: ${details.balance.toStringAsFixed(2)}',
                  style: FontCore.bodyStyle()),
              const SizedBox(height: 12),
              FxText(details.description, style: FontCore.bodyStyle()),
              const SizedBox(height: 16),
              FxText.subtitle('Screens', style: FontCore.headingStyle()),
              const SizedBox(height: 8),
              ...details.screens.map((s) => ListTile(
                    dense: true,
                    leading: const Icon(Icons.chevron_right),
                    title: FxText(s.title, style: FontCore.bodyStyle()),
                    subtitle: FxText(s.route, style: FontCore.bodyStyle()),
                    onTap: () {},
                  )),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeHandler.currentTheme;
    final backgroundColor = theme.backgroundColor;
    final headingColor = theme.headingColor;

    Widget walletsGrid() {
      return SafeObx(() {
        //return Container();
        final tabs = widget.controller.tabs;
        if (tabs.isEmpty) {
          return Center(
              child: FxText('No wallets', style: FontCore.bodyStyle()));
        }
        return GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(16),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: tabs
              .map((t) => InkWell(
                    onTap: () async {
                      await widget.controller.selectWallet(t.id);
                      // On narrow/mobile layouts, present details as a bottom sheet
                      if (!mounted) return;
                      final width = MediaQuery.of(context).size.width;
                      if (width < 900) {
                        await _showDetailsBottomSheetIfAvailable();
                      }
                    },
                    child: Card(
                      color: theme.navBarColor,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.account_balance_wallet_outlined,
                                  size: 28),
                              const SizedBox(height: 8),
                              FxText(t.name,
                                  align: TextAlign.center,
                                  style: FontCore.bodyStyle()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ))
              .toList(),
        );
      });
    }

    Widget detailsSidebar(double width) {
      return SafeObx(() {
        final details = widget.controller.selectedWalletDetails.value;
        if (details == null) {
          return Container(
            width: width,
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Center(
                child: FxText('Select a wallet', style: FontCore.bodyStyle())),
          );
        }
        return Container(
          width: width,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  const Icon(Icons.account_balance_wallet_outlined),
                  const SizedBox(width: 8),
                  FxText.subtitle(details.name, style: FontCore.headingStyle()),
                ],
              ),
              const SizedBox(height: 12),
              FxText('Currency: ${details.currency}',
                  style: FontCore.bodyStyle()),
              FxText('Balance: ${details.balance.toStringAsFixed(2)}',
                  style: FontCore.bodyStyle()),
              const SizedBox(height: 12),
              FxText(details.description, style: FontCore.bodyStyle()),
              const SizedBox(height: 16),
              FxText.subtitle('Screens', style: FontCore.headingStyle()),
              const SizedBox(height: 8),
              ...details.screens.map((s) => ListTile(
                    dense: true,
                    leading: const Icon(Icons.chevron_right),
                    title: FxText(s.title, style: FontCore.bodyStyle()),
                    subtitle: FxText(s.route, style: FontCore.bodyStyle()),
                    onTap: () {},
                  )),
            ],
          ),
        );
      });
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        centerTitle: true,
        // title: const Text('Home • T2'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FxText(
              'Home for template 2',
              color: headingColor,
              size: 24,
              style: FontCore.headingStyle(),
            ),
            const SizedBox(height: 32),
            FxText(
              'SDUI Dynamic Screens',
              color: headingColor,
              size: 18,
              style: FontCore.headingStyle(),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.dynamic_form),
              label: const Text('Test SDUI Screen'),
              onPressed: () {
                // Navigate to a test SDUI screen
                // Replace 'test_screen' with your actual screen ID
                context.go('/screen/test_screen?tenantId=test_tenant');
              },
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                // Show instructions
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('SDUI Navigation'),
                    content: const Text(
                      'To view SDUI screens:\n\n'
                      '1. Build a screen in Admin Web CRM\n'
                      '2. Save it with a Screen ID (e.g., "home_v1")\n'
                      '3. Navigate using:\n'
                      '   context.go(\'/screen/SCREEN_ID?tenantId=TENANT_ID\')\n\n'
                      'Example:\n'
                      'context.go(\'/screen/home_v1?tenantId=tenant_123\')',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('How to use SDUI?'),
            ),
          ],
        ),
      ),
      /*  RefreshIndicator(
        onRefresh: widget.controller.onRefresh,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final hasSidebar = constraints.maxWidth >= 900;
            if (!hasSidebar) {
              // Narrow layout: stack details as bottom sheet when selection changes
              return walletsGrid();
            }
            return Row(
              children: [
                Expanded(child: walletsGrid()),
                detailsSidebar(340),
              ],
            );
          },
        ),
      ),
       */
      /* floatingActionButton: FloatingActionButton(
        heroTag: 'home_fab',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: FxText(widget.controller.executeAction()))),
        child: const Icon(Icons.play_arrow),
      ), */
    );
  }
}
