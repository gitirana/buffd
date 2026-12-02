import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:material_ui/material_ui.dart';

const String figmaNode =
    'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=';

const String componentsPath = '[Componentes]';

const String foundationsPath = '[Fundamentos]';

const String patternsPath = '[Padrões]';

const double mobileWidth = 393;

const Map<GameStatus, String> statusLabels = {
  GameStatus.wantToPlay: 'Quero jogar',
  GameStatus.playing: 'Jogando',
  GameStatus.beaten: 'Zerado',
  GameStatus.completed: '100%',
  GameStatus.paused: 'Pausado',
  GameStatus.abandoned: 'Abandonado',
};

class CatalogFrame extends StatelessWidget {
  const CatalogFrame({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.spacingXl),
      child: child,
    ),
  );
}

class CatalogColumn extends StatelessWidget {
  const CatalogColumn({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.spacingXl,
    children: children,
  );
}

class CatalogRow extends StatelessWidget {
  const CatalogRow({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.spacingLg,
    runSpacing: AppSpacing.spacingLg,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: children,
  );
}
