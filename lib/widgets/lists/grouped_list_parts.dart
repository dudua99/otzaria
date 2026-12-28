import 'package:flutter/material.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/layout/app_card.dart';

/// כותרת קבוצה ברשימה מקובצת (סימניות, היסטוריה, הערות): שם הקבוצה בצבע
/// הראשי. בלי כותרת נשאר רק רווח בין הקבוצות.
class GroupedListHeader extends StatelessWidget {
  const GroupedListHeader({super.key, this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    if (title == null || title.isEmpty) {
      return const SizedBox(height: 12);
    }
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(
        top: AppTokens.spaceMD,
        bottom: AppTokens.spaceSM,
      ),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

/// שורה ברשימה מקובצת בסגנון [AppCard.section]: רקע הכרטיס, פינות מעוגלות
/// רק בראש הקבוצה ובסופה ורווח [AppCard.sectionSpacing] בין השורות. כל שורה
/// נבנית לבד, כדי שהרשימה תישאר עצלה.
class GroupedListRow extends StatelessWidget {
  const GroupedListRow({
    super.key,
    required this.isFirstInGroup,
    required this.isLastInGroup,
    required this.child,
  });

  final bool isFirstInGroup;
  final bool isLastInGroup;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(AppTokens.radius);
    Widget content = ClipRRect(
      borderRadius: BorderRadius.vertical(
        top: isFirstInGroup ? radius : Radius.zero,
        bottom: isLastInGroup ? radius : Radius.zero,
      ),
      child: Material(color: AppSurfaces.card(context), child: child),
    );
    if (!isLastInGroup) {
      content = Padding(
        padding: const EdgeInsets.only(bottom: AppCard.sectionSpacing),
        child: content,
      );
    }
    return content;
  }
}
