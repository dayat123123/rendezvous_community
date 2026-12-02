import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';

class CommunitySelectedChip extends StatelessWidget {
  const CommunitySelectedChip({
    super.key,
    required this.label,
    this.leading,
    this.onRemove,
    this.removeTooltip,
    this.maxLabelWidth = 140,
  });

  static const double height = 26;
  static const double avatarRadius = 9;

  final String label;
  final Widget? leading;
  final VoidCallback? onRemove;
  final String? removeTooltip;
  final double maxLabelWidth;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    return Container(
      height: height,
      padding: EdgeInsetsDirectional.fromSTEB(leading == null ? 10 : 4, 3, 6, 3),
      decoration: BoxDecoration(
        color: style.selectionFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.fromBorderSide(style.selectionSide),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading case final avatar?) ...[avatar, const SizedBox(width: 6)],
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxLabelWidth),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style.selectionLabel(style.typography.label).copyWith(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 4),
          Tooltip(
            message: removeTooltip ?? MaterialLocalizations.of(context).deleteButtonTooltip,
            child: InkWell(
              onTap: onRemove,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Icon(Icons.close_rounded, size: 12, color: style.textSecondary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
