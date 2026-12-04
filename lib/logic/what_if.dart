/// Bytes freed if every selected item is permanently deleted (SYSTEM_DESIGN §7.4).
int selectedBytes(Iterable<int> sizes) =>
    sizes.fold(0, (sum, size) => sum + size);
