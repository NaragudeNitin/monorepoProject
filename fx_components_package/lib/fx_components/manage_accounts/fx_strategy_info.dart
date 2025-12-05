import 'package:flutter/material.dart';
import 'package:fx_components/fx_components/manage_accounts/fx_tooltip_new.dart';

class FxStrategyInfo extends StatelessWidget {
  final String followers;
  final String visibility;
  final String risk;
  final String publisherName;
  final String? publisherImage;
  final String publishedOn;
  final String upfrontFee;
  final String upfrontFeeNote;
  final String performanceFee;
  final String performanceFeeNote;
  final String managementFee;
  final String managementFeeNote;
  final String subscriptionFee;
  final String subscriptionFeeNote;

  // Optional map of fee tooltips. Keys: 'upfront', 'performance', 'management', 'subscription'
  final Map<String, String>? feeTooltips;

  const FxStrategyInfo({
    super.key,
    required this.followers,
    required this.visibility,
    required this.risk,
    required this.publisherName,
    this.publisherImage,
    required this.publishedOn,
    required this.upfrontFee,
    required this.upfrontFeeNote,
    required this.performanceFee,
    required this.performanceFeeNote,
    required this.managementFee,
    required this.managementFeeNote,
    required this.subscriptionFee,
    required this.subscriptionFeeNote,
    this.feeTooltips,
  });

  Widget _feeRow(
    String label,
    String value,
    String note, {
    String? tooltipText,
    Widget? tooltip,
    Widget? suffix,
    bool isLast = false,
  }) {
    final tooltipWidget = tooltipText != null
        ? FxTooltip(
            message: tooltipText,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            textStyle: const TextStyle(fontSize: 12, color: Colors.white),
            child: const Icon(Icons.info_outline, size: 16, color: Colors.grey),
          )
        : tooltip;

    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side: Label and tooltip
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          label,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (tooltipWidget != null) ...[
                        const SizedBox(width: 4),
                        tooltipWidget,
                      ],
                      if (suffix != null) ...[const SizedBox(width: 4), suffix],
                    ],
                  ),
                ),

                // Right side: Value and note
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        value,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Text(
                        note,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        if (!isLast) const Divider(height: 20),
      ],
    );
  }

  Widget _buildAvatarWidget() {
    final defaultAvatar = CircleAvatar(
      radius: 14,
      backgroundColor: Colors.grey.shade300,
      child: Text(
        publisherName.isNotEmpty ? publisherName[0].toUpperCase() : '?',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    if (publisherImage == null || publisherImage!.isEmpty) {
      return defaultAvatar;
    }

    return CircleAvatar(
      radius: 14,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: Image.network(
          publisherImage!,
          width: 28,
          height: 28,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => defaultAvatar,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const SizedBox(
              width: 28,
              height: 28,
              child: Center(
                child: SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tags Row
          Wrap(
            spacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.people, size: 16, color: Colors.blue),
                label: Text(followers),
                backgroundColor: Colors.blue.shade50,
                labelStyle: TextStyle(
                  color: Colors.blue.shade700,
                  fontSize: 12,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
              Chip(
                label: Text(visibility, style: const TextStyle(fontSize: 12)),
                backgroundColor: Colors.purple.shade50,
                labelStyle: TextStyle(color: Colors.purple.shade700),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
              Chip(
                label: Text("Risk $risk", style: const TextStyle(fontSize: 12)),
                backgroundColor: Colors.red.shade50,
                labelStyle: TextStyle(color: Colors.red.shade600),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Publisher + Date
          Row(
            children: [
              const Text("Publisher name:", style: TextStyle(fontSize: 13)),
              const Spacer(),
              _buildAvatarWidget(),
              const SizedBox(width: 6),
              Text(
                publisherName,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                "Published on:",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
              const Spacer(),
              Text(
                publishedOn,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeesCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _feeRow(
            'Upfront Fee',
            upfrontFee,
            upfrontFeeNote,
            tooltipText: feeTooltips?['upfront'],
          ),
          const SizedBox(height: 8),
          _feeRow(
            'Performance Fee',
            performanceFee,
            performanceFeeNote,
            tooltipText: feeTooltips?['performance'],
          ),
          const SizedBox(height: 8),
          _feeRow(
            'Management Fee',
            managementFee,
            managementFeeNote,
            tooltipText: feeTooltips?['management'],
          ),
          const SizedBox(height: 8),
          _feeRow(
            'Subscription Fee',
            subscriptionFee,
            subscriptionFeeNote,
            tooltipText: feeTooltips?['subscription'],
            isLast: true,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [_buildInfoCard(), _buildFeesCard()],
    );
  }
}
