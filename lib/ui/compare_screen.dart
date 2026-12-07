import 'package:material_ui/material_ui.dart';

/// S06 stands here until #47.
class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key, required this.mediaId});

  final int mediaId;

  static Route<void> page(int mediaId) => MaterialPageRoute(
    settings: const RouteSettings(name: 'compare'),
    builder: (_) => CompareScreen(mediaId: mediaId),
  );

  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar());
}
