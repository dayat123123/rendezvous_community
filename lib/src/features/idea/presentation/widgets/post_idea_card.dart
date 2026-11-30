import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rendezvous_community/src/app/community_scope.dart';
import 'package:rendezvous_community/src/features/feed/presentation/builders/community_feed_builders.dart';
import 'package:rendezvous_community/src/features/feed/presentation/builders/community_feed_details.dart';
import 'package:rendezvous_community/src/features/idea/domain/entities/post_idea.dart';
import 'package:rendezvous_community/src/features/idea/domain/repositories/idea_repository.dart';
import 'package:rendezvous_community/src/shared/presentation/l10n/l10n.dart';
import 'package:rendezvous_community/src/shared/presentation/theme/community_style.dart';
import 'package:rendezvous_community/src/shared/presentation/widgets/feedback.dart';

extension IdeaTexts on CommunityLocalizations {
  String ideaPrice(num value) => NumberFormat.decimalPattern(localeName).format(value);

  String ideaPercent(double value) => '${NumberFormat('+#,##0.##;-#,##0.##', localeName).format(value)}%';

  String ideaDate(DateTime date) => DateFormat.yMMMd(localeName).format(date);

  String ideaStatusLabel(IdeaStatus status) => switch (status) {
    IdeaStatus.pending => ideaStatusPending,
    IdeaStatus.open => ideaStatusOpen,
    IdeaStatus.targetHit => ideaStatusTargetHit,
    IdeaStatus.stopHit => ideaStatusStopHit,
    IdeaStatus.expired => ideaStatusExpired,
    IdeaStatus.closed => ideaStatusClosed,
    IdeaStatus.voided => ideaStatusVoid,
  };
}

class PostIdeaCard extends StatefulWidget {
  const PostIdeaCard({super.key, required this.postId, required this.idea});

  final String postId;
  final PostIdea idea;

  @override
  State<PostIdeaCard> createState() => _PostIdeaCardState();
}

class _PostIdeaCardState extends State<PostIdeaCard> {
  late PostIdea _idea = widget.idea;
  bool _busy = false;

  @override
  void didUpdateWidget(PostIdeaCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.idea != widget.idea || oldWidget.postId != widget.postId) _idea = widget.idea;
  }

  IdeaRepository? get _repository => switch (CommunityScope.maybeOf(context)?.feed) {
    final IdeaRepository repository => repository,
    _ => null,
  };

  Future<void> _run(Future<PostIdea> Function(IdeaRepository repository) action) async {
    final repository = _repository;
    if (repository == null || _busy) return;
    setState(() => _busy = true);
    try {
      final idea = await action(repository);
      if (mounted) setState(() => _idea = idea);
    } catch (error) {
      if (mounted) showCommunityError(context, error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _close() async {
    final l10n = context.communityL10n;
    if (!await confirmCommunityAction(context, l10n.ideaCloseBody, confirmLabel: l10n.ideaClose)) return;
    if (mounted) await _run((repository) => repository.closeIdea(widget.postId));
  }

  bool _canFollow(PostIdea idea) =>
      _repository != null && (idea.canFollow || (idea.isFollowing && idea.status.isActive));

  bool _canClose(PostIdea idea) => _repository != null && idea.canClose;

  @override
  Widget build(BuildContext context) {
    final idea = _idea;
    final canFollow = _canFollow(idea);
    final canClose = _canClose(idea);
    final details = CommunityIdeaCardDetails(
      postId: widget.postId,
      idea: idea,
      busy: _busy,
      onToggleFollow: canFollow && !_busy
          ? () => _run((r) => r.followIdea(widget.postId, follow: !idea.isFollowing))
          : null,
      onClose: canClose && !_busy ? _close : null,
    );
    return buildFeedPart((b) => b.ideaCard, context, details, _defaultCard(context, details));
  }

  Widget _defaultCard(BuildContext context, CommunityIdeaCardDetails details) {
    final l10n = context.communityL10n;
    final style = CommunityStyle.of(context);
    final spacing = style.spacing;
    final idea = details.idea;
    final meta = style.typography.meta;
    final value = style.typography.label;
    final bullish = idea.direction == IdeaDirection.bullish;
    final canFollow = _canFollow(idea);
    final canClose = _canClose(idea);
    final entry = idea.entryPrice;
    final entryDate = idea.entryDate;
    Widget fact(String label, String text, {Key? key}) => Padding(
      key: key,
      padding: EdgeInsets.only(top: spacing.xs),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '$label  ', style: meta),
            TextSpan(text: text, style: value),
          ],
        ),
      ),
    );

    return DecoratedBox(
      key: ValueKey('post-idea-${widget.postId}'),
      decoration: style.cardDecoration(),
      child: Padding(
        padding: EdgeInsets.all(spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.track_changes, size: 18, color: style.accent),
                SizedBox(width: spacing.sm),
                Expanded(
                  child: Text(
                    '${l10n.ideaEditorTitle} · \$${idea.stockCode}',
                    style: style.typography.sectionTitle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                DecoratedBox(
                  decoration: ShapeDecoration(color: style.pill, shape: const StadiumBorder()),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: spacing.xxs),
                    child: Text(
                      l10n.ideaStatusLabel(idea.status),
                      key: const ValueKey('post-idea-status'),
                      style: meta.copyWith(color: style.onPill),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: spacing.xs),
            Row(
              children: [
                Icon(bullish ? Icons.trending_up : Icons.trending_down, size: 16, color: style.textSecondary),
                SizedBox(width: spacing.xs),
                Text(bullish ? l10n.sentimentBullish : l10n.sentimentBearish, style: value),
                Text('  ·  ${l10n.ideaHorizonDays(idea.horizonDays)}', style: meta),
              ],
            ),
            if (idea.targetPrice case final int target) fact(l10n.ideaTarget, l10n.ideaPrice(target)),
            if (idea.stopPrice case final int stop) fact(l10n.ideaStop, l10n.ideaPrice(stop)),
            if (entry != null)
              fact(
                l10n.ideaEntry,
                entryDate == null ? l10n.ideaPrice(entry) : '${l10n.ideaPrice(entry)} (${l10n.ideaDate(entryDate)})',
              ),
            if (idea.status == IdeaStatus.open) ...[
              if ((idea.lastClose, idea.lastChangePct) case (final double close, final double pct))
                fact(l10n.ideaLastClose, '${l10n.ideaPrice(close)} (${l10n.ideaPercent(pct)})'),
              fact(l10n.ideaHorizonLabel, l10n.ideaDaysProgress(idea.daysUsed, idea.horizonDays)),
            ],
            if (idea.resultPrice case final double result)
              fact(l10n.ideaResult, switch (idea.resolvedDate) {
                final DateTime day => '${l10n.ideaPrice(result)} (${l10n.ideaDate(day)})',
                null => l10n.ideaPrice(result),
              }),
            if (idea.changePct case final double change)
              fact(l10n.ideaChange, l10n.ideaPercent(change), key: const ValueKey('post-idea-change')),
            if (idea.status == IdeaStatus.voided && (idea.voidReason ?? '').isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: spacing.xs),
                child: Text(l10n.ideaVoidReason(idea.voidReason!), style: meta),
              ),
            if (idea.closeRequested && idea.status.isActive)
              Padding(
                padding: EdgeInsets.only(top: spacing.xs),
                child: Text(l10n.ideaCloseRequested, style: meta),
              ),
            if (canFollow || canClose || idea.followerCount != null)
              Padding(
                padding: EdgeInsets.only(top: spacing.sm),
                child: Wrap(
                  spacing: spacing.sm,
                  runSpacing: spacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (canFollow)
                      idea.isFollowing
                          ? OutlinedButton.icon(
                              key: const ValueKey('post-idea-follow'),
                              style: style.secondaryButtonStyle(),
                              onPressed: _busy ? null : () => _run((r) => r.followIdea(widget.postId, follow: false)),
                              icon: const Icon(Icons.check, size: 16),
                              label: Text(l10n.ideaFollowing),
                            )
                          : FilledButton.icon(
                              key: const ValueKey('post-idea-follow'),
                              style: style.primaryButtonStyle(),
                              onPressed: _busy ? null : () => _run((r) => r.followIdea(widget.postId)),
                              icon: const Icon(Icons.add, size: 16),
                              label: Text(l10n.ideaFollow),
                            ),
                    if (canClose)
                      OutlinedButton(
                        key: const ValueKey('post-idea-close'),
                        style: style.secondaryButtonStyle(),
                        onPressed: _busy ? null : _close,
                        child: Text(l10n.ideaClose),
                      ),
                    if (idea.followerCount case final int count)
                      Text(l10n.followers(count), key: const ValueKey('post-idea-followers'), style: meta),
                  ],
                ),
              ),
            SizedBox(height: spacing.sm),
            Text(l10n.ideaDisclaimer, style: meta.copyWith(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}
