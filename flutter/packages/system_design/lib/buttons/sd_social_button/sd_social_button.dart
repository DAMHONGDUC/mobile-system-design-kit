import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_design_theme/system_design_theme.dart';

import '../sd_button/sd_button.dart';

/// The accounts a user can continue with. Each logo's margin in its file draws all of them equally wide.
enum SDSocialProvider {
  apple('apple'),
  google('google');

  const SDSocialProvider(this._file);

  final String _file;

  String get logo => 'packages/system_design/assets/social/$_file.svg';
}

/// "Continue with Apple", "Continue with Google": an [SDButton] with that company's logo at its start.
/// Stacked, the logos stand in one column and the labels are centred, however long each label is.
class SDSocialButton extends StatelessWidget {
  const SDSocialButton({super.key, required this.provider, required this.label, required this.onPressed, this.variant = SDButtonVariant.secondary});

  final SDSocialProvider provider;
  final String label;
  final VoidCallback? onPressed;
  final SDButtonVariant variant;

  @override
  Widget build(BuildContext context) => SDButton(
    label: label,
    onPressed: onPressed,
    variant: variant,
    leading: (Color foreground) => SvgPicture.asset(
      provider.logo,
      width: SDDimension.socialLogo,
      height: SDDimension.socialLogo,
      theme: SvgTheme(currentColor: foreground),
      excludeFromSemantics: true,
    ),
  );
}
