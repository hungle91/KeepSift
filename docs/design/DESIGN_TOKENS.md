# KeepSift – Design tokens

Ghi lại giao diện app đang dùng tại `main@d17542b` (2026-12-04). Nguồn trong code: `appTheme` ở `lib/ui/theme.dart` (seed `Colors.indigo`); quy tắc lấy từ [SYSTEM_DESIGN.md](../SYSTEM_DESIGN.md) §7 và §16. Bản xem trực quan (riêng tư): https://claude.ai/artifact/3fpBLFUc1d156oXkZZTFbm

## Nguyên tắc nội dung

- Nói thật: "giải phóng ngay" và "đang chờ trong thùng rác" là hai con số riêng; file trong thùng rác vẫn chiếm dung lượng đến 30 ngày (§7.5).
- Nút xoá chính: chuyển vào thùng rác (hoàn tác trong 30 ngày). Nút phụ: xoá vĩnh viễn và giải phóng ngay.
- Mọi đề xuất xoá đều kèm lý do.
- Thẻ gợi ý chỉ hiện số liệu thật; tiến trình thật, không trì hoãn giả.
- Ảnh không rời máy.
- "KeepSift" không dịch. Không nối chuỗi; số nhiều dùng ICU `plural`.

## Màu

Material 3, seed `Colors.indigo`, sáng/tối theo hệ thống. Dùng role qua `Theme.of(context).colorScheme`, không hardcode hex. `error` chỉ cho lỗi và xoá vĩnh viễn.

| Token | Sáng | Tối |
|---|---|---|
| `primary` | `#515b92` | `#bac3ff` |
| `on-primary` | `#ffffff` | `#222c61` |
| `primary-container` | `#dee0ff` | `#394379` |
| `on-primary-container` | `#394379` | `#dee0ff` |
| `secondary` | `#5b5d72` | `#c3c5dd` |
| `on-secondary` | `#ffffff` | `#2d2f42` |
| `secondary-container` | `#e0e1f9` | `#434659` |
| `on-secondary-container` | `#434659` | `#e0e1f9` |
| `tertiary` | `#77536d` | `#e6bad7` |
| `on-tertiary` | `#ffffff` | `#44263d` |
| `tertiary-container` | `#ffd7f1` | `#5d3c55` |
| `on-tertiary-container` | `#5d3c55` | `#ffd7f1` |
| `error` | `#ba1a1a` | `#ffb4ab` |
| `on-error` | `#ffffff` | `#690005` |
| `error-container` | `#ffdad6` | `#93000a` |
| `on-error-container` | `#93000a` | `#ffdad6` |
| `surface` | `#fbf8ff` | `#121318` |
| `on-surface` | `#1b1b21` | `#e4e1e9` |
| `on-surface-variant` | `#46464f` | `#c7c5d0` |
| `surface-container-lowest` | `#ffffff` | `#0d0e13` |
| `surface-container-low` | `#f5f2fa` | `#1b1b21` |
| `surface-container` | `#efedf4` | `#1f1f25` |
| `surface-container-high` | `#e9e7ef` | `#29292f` |
| `surface-container-highest` | `#e4e1e9` | `#34343a` |
| `outline` | `#767680` | `#90909a` |
| `outline-variant` | `#c7c5d0` | `#46464f` |
| `inverse-surface` | `#303036` | `#e4e1e9` |
| `on-inverse-surface` | `#f2eff7` | `#303036` |
| `inverse-primary` | `#bac3ff` | `#515b92` |

## Chữ

Font hệ thống (Roboto; CJK, Thái, Ả Rập, Devanagari dùng font hệ thống), không đóng gói font. Thang Material 3:

| Style | Cỡ / dòng | Weight | Letter spacing |
|---|---|---|---|
| `display-large` | 57px / 64px | 400 | -0.25px |
| `display-medium` | 45px / 52px | 400 | 0 |
| `display-small` | 36px / 44px | 400 | 0 |
| `headline-large` | 32px / 40px | 400 | 0 |
| `headline-medium` | 28px / 36px | 400 | 0 |
| `headline-small` | 24px / 32px | 400 | 0 |
| `title-large` | 22px / 28px | 400 | 0 |
| `title-medium` | 16px / 24px | 500 | 0.15px |
| `title-small` | 14px / 20px | 500 | 0.1px |
| `body-large` | 16px / 24px | 400 | 0.5px |
| `body-medium` | 14px / 20px | 400 | 0.25px |
| `body-small` | 12px / 16px | 400 | 0.4px |
| `label-large` | 14px / 20px | 500 | 0.1px |
| `label-medium` | 12px / 16px | 500 | 0.5px |
| `label-small` | 11px / 16px | 500 | 0.5px |

## Khoảng cách và bo góc

`[DECISION]` Mặc định Material 3 trên lưới 4dp.

| Token | Giá trị |
|---|---|
| `space-4` | 4px |
| `space-8` | 8px |
| `space-16` | 16px |
| `space-24` | 24px |
| `radius-xs` | 4px |
| `radius-sm` | 8px |
| `radius-md` | 12px |
| `radius-xl` | 28px |
| `radius-full` | 9999px |

## Bố cục và thành phần

- Màn hình: app bar + nội dung.
- Một nút chính mỗi màn (`FilledButton`).
- Màn chọn mục: thanh What-if cố định cuối màn, "Đã chọn N ảnh · X MB" (§7.4).
- Chưa có component tự viết.
- Token trong code: `lib/ui/theme.dart` (`appTheme`, `CategoryColors`, `Space`, `Radii`).

## Đa ngôn ngữ và trợ năng

- 20 ngôn ngữ, dự phòng `en`. Tiếng Ả Rập RTL: dùng `start`/`end`, `EdgeInsetsDirectional`, `AlignmentDirectional`.
- Chuỗi có thể dài hơn tiếng Anh khoảng 30% `[HYP]`: không cố định rộng/cao; nút xoá không được cắt chữ.
- Hỗ trợ cỡ chữ hệ thống lớn.

## Biểu tượng và thương hiệu

- Material Icons; biểu tượng có hướng tự lật trong RTL.
- Chưa có logo: launcher icon vẫn là mặc định của Flutter.
