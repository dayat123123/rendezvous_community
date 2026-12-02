import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';

const double communityMenuIconGap = 10;

class CommunityPopupMenuButton<T> extends StatelessWidget {
  const CommunityPopupMenuButton({
    super.key,
    required this.itemBuilder,
    this.initialValue,
    this.onOpened,
    this.onSelected,
    this.onCanceled,
    this.tooltip,
    this.padding = const EdgeInsets.all(8),
    this.menuPadding,
    this.child,
    this.icon,
    this.iconSize,
    this.iconColor,
    this.color,
    this.offset = Offset.zero,
    this.enabled = true,
    this.constraints,
    this.position,
    this.style,
    this.useRootNavigator = false,
  });

  final PopupMenuItemBuilder<T> itemBuilder;
  final T? initialValue;
  final VoidCallback? onOpened;
  final PopupMenuItemSelected<T>? onSelected;
  final PopupMenuCanceled? onCanceled;
  final String? tooltip;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? menuPadding;
  final Widget? child;
  final Widget? icon;
  final double? iconSize;
  final Color? iconColor;
  final Color? color;
  final Offset offset;
  final bool enabled;
  final BoxConstraints? constraints;
  final PopupMenuPosition? position;
  final ButtonStyle? style;
  final bool useRootNavigator;

  @override
  Widget build(BuildContext context) => PopupMenuButton<T>(
    itemBuilder: itemBuilder,
    initialValue: initialValue,
    onOpened: onOpened,
    onSelected: onSelected,
    onCanceled: onCanceled,
    tooltip: tooltip,
    padding: padding,
    menuPadding: menuPadding,
    icon: icon,
    iconSize: iconSize,
    iconColor: iconColor,
    color: color,
    offset: offset,
    enabled: enabled,
    constraints: constraints,
    position: position,
    style: style,
    useRootNavigator: useRootNavigator,
    popUpAnimationStyle: CommunityStyle.of(context).menuAnimation,
    child: child,
  );
}

class CommunitySelectMenu<T> extends StatelessWidget {
  const CommunitySelectMenu({
    super.key,
    required this.value,
    required this.options,
    required this.labelOf,
    this.onChanged,
    this.tooltip,
    this.textStyle,
  });

  final T value;
  final List<T> options;
  final String Function(T value) labelOf;
  final ValueChanged<T>? onChanged;
  final String? tooltip;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final onChanged = this.onChanged;
    return CommunityPopupMenuButton<T>(
      tooltip: tooltip ?? '',
      enabled: onChanged != null,
      initialValue: value,
      padding: EdgeInsets.zero,
      onSelected: onChanged,
      itemBuilder: (menuContext) => [
        for (final option in options)
          communityMenuItem<T>(menuContext, value: option, checked: option == value, label: labelOf(option)),
      ],
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing.xs, vertical: spacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              labelOf(value),
              style:
                  textStyle ??
                  style.typography.body.copyWith(
                    fontSize: 14,
                    color: onChanged == null ? style.textTertiary : style.textPrimary,
                  ),
            ),
            Icon(Icons.arrow_drop_down, size: 20, color: style.textSecondary),
          ],
        ),
      ),
    );
  }
}

class CommunityPopupMenuItem<T> extends PopupMenuItem<T> {
  const CommunityPopupMenuItem({
    super.key,
    super.value,
    super.onTap,
    super.enabled,
    super.height,
    super.padding,
    super.textStyle,
    super.labelTextStyle,
    super.mouseCursor,
    required super.child,
  });

  @override
  PopupMenuItemState<T, CommunityPopupMenuItem<T>> createState() => _CommunityPopupMenuItemState<T>();
}

class _CommunityPopupMenuItemState<T> extends PopupMenuItemState<T, CommunityPopupMenuItem<T>> {
  @override
  Widget build(BuildContext context) {
    final radius = CommunityStyle.of(context).menuItemRadius;
    if (radius <= 0) return super.build(context);
    return Material(
      type: MaterialType.transparency,
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      clipBehavior: Clip.antiAlias,
      child: super.build(context),
    );
  }
}

CommunityPopupMenuItem<T> communityMenuItem<T>(
  BuildContext context, {
  required T value,
  required String label,
  IconData? icon,
  bool danger = false,
  bool? checked,
  bool enabled = true,
  Color? color,
  Key? key,
}) {
  final style = CommunityStyle.of(context);
  final textColor = danger ? style.danger : color ?? style.textPrimary;
  final iconColor = danger ? style.danger : color ?? style.textSecondary;
  final leading = checked == null ? icon : (checked ? style.icons.check : null);
  final hasLeading = checked != null || icon != null;
  final fill = checked == true ? style.menuSelectedFill : null;
  final row = Row(
    children: [
      if (hasLeading) ...[
        if (leading == null)
          SizedBox.square(dimension: style.menuIconSize)
        else
          Icon(leading, size: style.menuIconSize, color: iconColor),
        const SizedBox(width: communityMenuIconGap),
      ],
      Flexible(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style.typography.body.copyWith(
            fontSize: 12,
            color: textColor,
            fontWeight: checked == true ? style.selectedWeight : null,
          ),
        ),
      ),
    ],
  );
  return CommunityPopupMenuItem<T>(
    key: key,
    value: value,
    enabled: enabled,
    height: style.menuItemHeight,
    child: fill == null
        ? row
        : DecoratedBox(
            decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(style.menuItemRadius)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: style.spacing.xs),
              child: row,
            ),
          ),
  );
}
