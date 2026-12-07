import 'package:material_ui/material_ui.dart';

/// S05 stands here until #46.
class GroupScreen extends StatelessWidget {
  const GroupScreen({super.key, required this.groupId});

  final int groupId;

  static Route<void> page(int groupId) => MaterialPageRoute(
    settings: const RouteSettings(name: 'group'),
    builder: (_) => GroupScreen(groupId: groupId),
  );

  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar());
}
