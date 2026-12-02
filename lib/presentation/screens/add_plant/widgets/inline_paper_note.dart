import 'package:material_ui/material_ui.dart';
import 'package:piantala/core/theme/app_colors.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/presentation/widgets/common/torn_paper_sheet.dart';

/// Nota inline su carta strappata per messaggi di validazione o errore nei
/// passi di aggiunta pianta.
class InlinePaperNote extends StatelessWidget {
  const InlinePaperNote({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = context.piantala;
    return TornPaperSheet(
      color: TornPaperColor.paperTan,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Text(text, style: theme.body.copyWith(color: theme.terracotta)),
    );
  }
}
