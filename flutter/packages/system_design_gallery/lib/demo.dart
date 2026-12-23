import 'package:material_ui/material_ui.dart';

/// Holds a value the way a screen would, so a control in the gallery really moves.
class Demo<T> extends StatefulWidget {
  const Demo(this.initial, this.builder, {super.key});

  final T initial;
  final Widget Function(T value, ValueChanged<T> set) builder;

  @override
  State<Demo<T>> createState() => _DemoState<T>();
}

class _DemoState<T> extends State<Demo<T>> {
  late T _value = widget.initial;

  @override
  Widget build(BuildContext context) {
    return widget.builder(_value, (T next) => setState(() => _value = next));
  }
}

/// A text controller that lives as long as the field shown.
class DemoField extends StatefulWidget {
  const DemoField(this.builder, {super.key, this.text = ''});

  final String text;
  final Widget Function(TextEditingController controller, FocusNode focus) builder;

  @override
  State<DemoField> createState() => _DemoFieldState();
}

class _DemoFieldState extends State<DemoField> {
  late final TextEditingController _controller = TextEditingController(text: widget.text);
  final FocusNode _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(_controller, _focus);
  }
}

/// Samples of one component under each other.
class Samples extends StatelessWidget {
  const Samples(this.children, {super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 12, children: children);
  }
}

/// Samples side by side at their own size.
class SampleRow extends StatelessWidget {
  const SampleRow(this.children, {super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: 12, runSpacing: 12, crossAxisAlignment: WrapCrossAlignment.center, children: children);
  }
}

void nothing() {}
