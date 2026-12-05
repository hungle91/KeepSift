import 'dart:math';

import '../data/core_api.g.dart';

/// Used space that no known category accounts for (SYSTEM_DESIGN §5.2).
/// Category sizes and used space are read at different moments, so the
/// difference is clamped at zero.
int otherBytes(StorageSummary s) => max(
  0,
  s.totalBytes -
      s.freeBytes -
      s.imageBytes -
      s.videoBytes -
      (s.audioBytes ?? 0),
);
