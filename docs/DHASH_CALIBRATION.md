# Hiệu chỉnh dHash theo T và W

Kết quả đo precision/recall của dHash (SD §5.3, §11 mục 2) trên bộ ảnh thử tổng hợp của #7. Dùng tài liệu này để chọn `T`, `W` trong §5.3 và để biết dHash một mình không phân biệt được những loại ảnh nào.

## Tái tạo

Chạy từ thư mục gốc repo:

```
for s in 1 2 3 4 5; do dart run tool/gen_testset.dart $s build/testset/seed$s; done
cd android
./gradlew :app:testDebugUnitTest --tests "*DHashCalibration*" -Pdataset=../../build/testset --rerun
```

Bảng được ghi vào `build/app/reports/dhash-calibration.md`. Không có `-Pdataset` thì test tự bỏ qua, nên CI không chạy phần đo. Gradle chỉ chuyển thuộc tính `-P` vào JVM của test; `-D` không có tác dụng.

## Cách đo

- Hàm hash là `dHash` trong `core/duplicate/DHash.kt`, cũng là hàm app dùng (`HASH_VERSION = 1`, ở `core/db/Entities.kt`).
- Thumbnail được mô phỏng thay cho `loadThumbnail(uri, Size(256, 256))`: thu ảnh sao cho cạnh dài bằng 256, nội suy bilinear của Java2D.
- Đo theo cặp. Một cặp được dự đoán "giống" khi thỏa cả ba điều kiện: `|Δtaken_at| ≤ W`, `Hamming ≤ T`, và hai ảnh cùng hướng (so `width > height`). Chưa lọc theo tỉ lệ khung.
- Các loại cặp dương:
  - `original` với một biến thể: `resized`, `requality`, `cropped`, `brightness`;
  - `burst`: cặp chụp liên tiếp, gồm hai ảnh `burst` của cùng một cảnh, hoặc `original` với một ảnh `burst`;
  - `screenshot_near`: `screenshot` với `screenshot_near`;
  - `variant_pair`: hai biến thể khác nhau của cùng cảnh, ví dụ `cropped` với `burst`;
  - `rotated`: mọi cặp có bản xoay. Điều kiện "cùng hướng" luôn loại các cặp này, nên chúng chỉ được báo riêng và không tính vào recall tổng.
- Các loại cặp âm. Ba loại đầu là âm khó:
  - `same_app`: hai ảnh chụp màn hình khác nhau của cùng một app;
  - `dark_same_room`: hai ảnh tối của cùng một phòng;
  - `dark_other_room`: hai ảnh tối của hai phòng khác nhau;
  - `same_outing`: hai cảnh thường của cùng một buổi chụp, cách nhau vài phút;
  - `other`: mọi cặp âm còn lại.
- Đo trên 5 bộ ảnh, seed từ 1 đến 5. Mỗi bộ có 396 ảnh và 78 210 cặp, trong đó 1 132 cặp dương (không tính `rotated`).
- Tiêu chí chọn ngưỡng:
  - T là giá trị lớn nhất mà ở W = ∞, mọi seed đều có precision ≥ 0,99 và không có FP nào ở âm khó.
  - W là mức nhỏ nhất mà recall của cặp chụp liên tiếp chênh không quá 0,02 so với W = ∞.
  - Phương án dự phòng (khi không T nào đạt tiêu chí trên): tính precision sau khi bỏ hẳn các cặp âm khó, như thể chúng đã bị loại trước bước so dHash.
- Khi không có cặp nào được dự đoán, precision được tính bằng 1.

## Kết quả

### Precision và recall tại W = ∞

| T | precision TB | precision min | precision min khi bỏ âm khó | recall TB | FP same_app max | FP dark_same_room max | FP dark_other_room max | FP same_outing max | FP other max |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.534 | 0.400 | 1.000 | 0.010 | 0 | 15 | 0 | 0 | 0 |
| 1 | 0.736 | 0.643 | 1.000 | 0.034 | 0 | 18 | 0 | 0 | 0 |
| 2 | 0.835 | 0.776 | 1.000 | 0.078 | 4 | 18 | 0 | 0 | 0 |
| 3 | 0.884 | 0.855 | 1.000 | 0.132 | 8 | 18 | 0 | 0 | 0 |
| 4 | 0.914 | 0.875 | 1.000 | 0.209 | 14 | 18 | 0 | 0 | 0 |
| 5 | 0.920 | 0.896 | 1.000 | 0.297 | 20 | 18 | 0 | 0 | 0 |
| 6 | 0.927 | 0.913 | 1.000 | 0.394 | 24 | 18 | 0 | 0 | 0 |
| 7 | 0.937 | 0.929 | 0.998 | 0.499 | 24 | 18 | 0 | 0 | 1 |
| 8 | 0.945 | 0.942 | 0.997 | 0.601 | 24 | 18 | 0 | 0 | 2 |
| 9 | 0.951 | 0.949 | 0.997 | 0.693 | 24 | 18 | 0 | 0 | 2 |
| 10 | 0.953 | 0.951 | 0.998 | 0.776 | 28 | 18 | 0 | 0 | 2 |
| 11 | 0.956 | 0.954 | 0.998 | 0.839 | 28 | 18 | 0 | 0 | 2 |
| 12 | 0.957 | 0.953 | 0.995 | 0.891 | 28 | 18 | 0 | 0 | 5 |

### Recall theo loại cặp dương tại W = ∞ (trung bình 5 seed)

| T | resized | requality | cropped | brightness | burst | screenshot_near | variant_pair | rotated |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.015 | 0.015 | 0.000 | 0.070 | 0.001 | 0.400 | 0.003 | 0.000 |
| 1 | 0.070 | 0.085 | 0.000 | 0.245 | 0.012 | 0.950 | 0.012 | 0.000 |
| 2 | 0.190 | 0.205 | 0.005 | 0.470 | 0.041 | 1.000 | 0.044 | 0.000 |
| 3 | 0.315 | 0.335 | 0.010 | 0.680 | 0.089 | 1.000 | 0.087 | 0.000 |
| 4 | 0.530 | 0.480 | 0.030 | 0.825 | 0.170 | 1.000 | 0.152 | 0.000 |
| 5 | 0.675 | 0.650 | 0.080 | 0.935 | 0.272 | 1.000 | 0.230 | 0.000 |
| 6 | 0.775 | 0.755 | 0.100 | 0.980 | 0.394 | 1.000 | 0.326 | 0.000 |
| 7 | 0.860 | 0.845 | 0.195 | 0.990 | 0.524 | 1.000 | 0.433 | 0.000 |
| 8 | 0.915 | 0.935 | 0.285 | 1.000 | 0.634 | 1.000 | 0.542 | 0.000 |
| 9 | 0.960 | 0.965 | 0.435 | 1.000 | 0.763 | 1.000 | 0.632 | 0.000 |
| 10 | 0.975 | 0.970 | 0.550 | 1.000 | 0.844 | 1.000 | 0.727 | 0.000 |
| 11 | 0.990 | 0.980 | 0.675 | 1.000 | 0.888 | 1.000 | 0.804 | 0.000 |
| 12 | 0.995 | 0.990 | 0.770 | 1.000 | 0.931 | 1.000 | 0.865 | 0.000 |

### Recall của cặp chụp liên tiếp theo W (trung bình 5 seed)

| T | 1 min | 2 min | 5 min | 10 min | 30 min | ∞ |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.000 | 0.000 | 0.001 | 0.001 | 0.001 | 0.001 |
| 1 | 0.003 | 0.003 | 0.008 | 0.008 | 0.012 | 0.012 |
| 2 | 0.012 | 0.012 | 0.024 | 0.028 | 0.041 | 0.041 |
| 3 | 0.029 | 0.029 | 0.052 | 0.055 | 0.089 | 0.089 |
| 4 | 0.067 | 0.068 | 0.111 | 0.115 | 0.170 | 0.170 |
| 5 | 0.100 | 0.102 | 0.172 | 0.179 | 0.270 | 0.272 |
| 6 | 0.146 | 0.148 | 0.247 | 0.260 | 0.392 | 0.394 |
| 7 | 0.195 | 0.199 | 0.333 | 0.349 | 0.522 | 0.524 |
| 8 | 0.231 | 0.236 | 0.403 | 0.423 | 0.632 | 0.634 |
| 9 | 0.272 | 0.279 | 0.482 | 0.505 | 0.760 | 0.763 |
| 10 | 0.301 | 0.311 | 0.534 | 0.563 | 0.841 | 0.844 |
| 11 | 0.317 | 0.328 | 0.561 | 0.594 | 0.885 | 0.888 |
| 12 | 0.328 | 0.338 | 0.583 | 0.617 | 0.927 | 0.931 |

### Precision theo W (thấp nhất trong 5 seed)

| T | 1 min | 2 min | 5 min | 10 min | 30 min | ∞ |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.348 | 0.348 | 0.375 | 0.400 | 0.400 | 0.400 |
| 1 | 0.615 | 0.615 | 0.615 | 0.615 | 0.643 | 0.643 |
| 2 | 0.750 | 0.750 | 0.750 | 0.750 | 0.776 | 0.776 |
| 3 | 0.815 | 0.817 | 0.824 | 0.829 | 0.855 | 0.855 |
| 4 | 0.830 | 0.831 | 0.842 | 0.845 | 0.875 | 0.875 |
| 5 | 0.852 | 0.854 | 0.865 | 0.869 | 0.896 | 0.896 |
| 6 | 0.871 | 0.872 | 0.885 | 0.888 | 0.913 | 0.913 |
| 7 | 0.889 | 0.891 | 0.903 | 0.906 | 0.929 | 0.929 |
| 8 | 0.903 | 0.904 | 0.919 | 0.921 | 0.942 | 0.942 |
| 9 | 0.909 | 0.910 | 0.928 | 0.931 | 0.949 | 0.949 |
| 10 | 0.911 | 0.912 | 0.932 | 0.936 | 0.951 | 0.951 |
| 11 | 0.917 | 0.918 | 0.937 | 0.941 | 0.954 | 0.954 |
| 12 | 0.920 | 0.921 | 0.940 | 0.944 | 0.956 | 0.953 |

### Độ sáng của ảnh `dark` và các ảnh còn lại

`brightness` (luma trung bình 0–255 của thumbnail mô phỏng, cùng hàm app dùng ở `core/duplicate/Sharpness.kt`), ngưỡng ảnh tối 40:

| seed | `dark` thấp nhất | `dark` cao nhất | ảnh khác thấp nhất | ảnh khác cao nhất | ảnh khác dưới ngưỡng | `dark` từ ngưỡng trở lên |
| --- | --- | --- | --- | --- | --- | --- |
| seed1 | 24,1 | 31,0 | 70,3 | 217,3 | 0 | 0 |
| seed2 | 25,2 | 29,3 | 76,9 | 221,2 | 0 | 0 |
| seed3 | 23,9 | 30,9 | 57,3 | 220,0 | 0 | 0 |
| seed4 | 22,8 | 31,7 | 73,3 | 217,1 | 0 | 0 |
| seed5 | 22,5 | 31,9 | 61,8 | 218,6 | 0 | 0 |

Ngưỡng 40 nằm giữa ảnh tối sáng nhất (31,9) và ảnh thường tối nhất (57,3), tách đúng cả 5 seed. Ảnh tối trong bộ thử do một chiếc đèn chiếm gần hết độ sáng; ảnh đêm thật có thể sáng hơn hoặc tối hơn, nên ngưỡng vẫn là `[HYP]`. Ảnh thường bị loại nhầm chỉ làm mất recall.

## Kết luận

1. **Không T nào đạt mục tiêu**, kể cả khi chỉ xét precision ≥ 0,99, vì dHash nhóm nhầm hai loại âm khó ở mọi T.
2. **Ảnh tối cùng phòng:** ở mọi seed, cả 18 cặp cùng phòng (3 phòng, mỗi phòng 6 cặp) đều có Hamming ≤ 1, và có tới 15 cặp trùng hash hoàn toàn. Đèn chiếm gần hết độ sáng, còn các vật mờ không làm đổi bit nào. Ảnh tối của hai phòng khác nhau thì không bị nhầm. Hạ T không giải quyết được.
3. **Ảnh chụp màn hình cùng app:** có FP từ T = 2, và lên tới 24 cặp ở T = 6. Ở T ≤ 1 không có FP, nhưng khi đó recall tổng chỉ khoảng 0,03.
4. **Ảnh thường khác nhau** (cùng buổi chụp hoặc khác hẳn): không có FP cho tới T = 6 ở cả 5 seed. FP đầu tiên xuất hiện ở T = 7, và đến T = 12 có 5 FP.
5. **Phương án dự phòng:** nếu loại ảnh tối và ảnh chụp màn hình khỏi bước tìm ảnh tương tự, tiêu chí precision ≥ 0,99 cho ra T = 12, W = 30 phút. Có hai cách hiểu "precision cao":
   - Ngưỡng 0,99: T = 12, chấp nhận tối đa 5 FP trên ảnh thường trong một seed.
   - Không FP nào trên ảnh thường: T = 6. Khi đó recall tổng là 0,394 và recall cặp chụp liên tiếp là 0,394. W = 30 phút (0,392 so với 0,394 ở W = ∞).
6. **Recall thấp hơn kỳ vọng:**
   - Ở T = 6, `resized` đạt 0,78, còn `cropped` chỉ 0,10.
   - Ảnh thử có nền chuyển màu dọc kèm nhiễu, nên các ô cạnh nhau theo chiều ngang gần như bằng nhau. Bit dHash ở những vùng phẳng như vậy dễ lật.
   - Cắt viền 4% làm lưới 9×8 lệch đi khoảng 1/3 ô.
7. **W:** recall cặp chụp liên tiếp tăng mạnh từ 10 phút lên 30 phút, rồi gần như đứng yên. Kết quả này phụ thuộc vào khoảng cách giữa các ảnh chụp liên tiếp mà bộ ảnh thử gán (2 s, 30 s, 4 phút, 12 phút, cộng dồn), nên chưa nói lên nhiều về ảnh thật.

## Độ nhạy theo cách thu thumbnail

Đã chạy thử một lần bằng area-average, gần với cách giải mã có lấy mẫu của Android hơn bilinear của Java2D. Muốn tái tạo, trong `thumbnailOf` của `DHashCalibrationTest`, thay `drawImage(source, 0, 0, width, height, null)` bằng `drawImage(source.getScaledInstance(width, height, java.awt.Image.SCALE_AREA_AVERAGING), 0, 0, null)`.

Lần chạy này dùng cách chia loại cặp cũ, khi mọi cặp có ảnh `burst` đều tính là cặp chụp liên tiếp. Kết luận không đổi: FP ảnh tối vẫn là 18 và FP same_app là 24 ở T = 6. Recall tăng 1–15 điểm tuỳ loại, ví dụ ở T = 6: `resized` 0,86, `cropped` 0,25, recall tổng 0,43.

Cách `loadThumbnail` thật thu ảnh trên máy vẫn là `[HYP]`, cần đo trên thiết bị (§11 mục 4). Thumbnail EXIF nhúng sẵn (khoảng 160×120) cũng chưa được mô phỏng. Emulator API 37 trả về 333×250 cho ảnh 4000×3000 khi yêu cầu 256×256 ([THUMBNAIL_BENCHMARK.md](THUMBNAIL_BENCHMARK.md)), khác với mô phỏng cạnh dài 256.

## Chi phí ghép nhóm trên toàn thư viện

Quét toàn thư viện so mọi cặp ảnh, không có cửa sổ thời gian (SD §5.3 tầng 2 bước 3, #88). Phần này đo bước ghép nhóm (`similarGroupsAmong` trong `core/duplicate/SimilarGroupFinder.kt`), không gồm việc tính ảnh nhỏ.

Tái tạo, từ thư mục `android`:

```
./gradlew :app:testDebugUnitTest --tests "*SimilarGroupsBenchmark*" -Pbenchmark=true --rerun
```

Bảng được ghi vào `build/app/reports/similar-benchmark.md`. Không có `-Pbenchmark` thì test tự bỏ qua.

- Hash sinh ngẫu nhiên theo seed, mọi ảnh cùng kích thước 4000×3000, T = 6.
- "Ảnh trong cụm nhỏ": phần ảnh nằm trong cụm 2–10 ảnh, mỗi ảnh lệch tâm cụm tối đa 4 bit; ảnh còn lại có hash ngẫu nhiên nên không ghép với ảnh nào.
- "Ảnh trong cụm lớn": số ảnh lệch một hash chung tối đa 2 bit, nên mọi cặp trong đó đều ghép được (3 000 ảnh là 4,5 triệu cặp). Mô phỏng timelapse hoặc ảnh chụp tài liệu.
- Thời gian là lần nhanh hơn trong hai lần chạy, trên JVM máy phát triển (JDK 17). Điện thoại chậm hơn vài lần; chưa đo trên thiết bị (việc của #89).

| Số ảnh | Ảnh trong cụm nhỏ | Ảnh trong cụm lớn | Số nhóm | Thời gian (ms) |
| --- | --- | --- | --- | --- |
| 20000 | 30% | 0 | 986 | 194 |
| 20000 | 70% | 0 | 2297 | 318 |
| 20000 | 30% | 3000 | 959 | 331 |
| 100000 | 30% | 0 | 4968 | 4578 |
| 100000 | 70% | 0 | 11581 | 7619 |
| 100000 | 30% | 3000 | 4904 | 4820 |

Chi phí tăng theo bình phương số ảnh: lượt đầu so mọi cặp, các lượt theo mức chỉ so ảnh có cặp ở mức đó. Tỉ lệ ảnh có cặp trong thư viện thật chưa biết, nên bảng đo cả 30% và 70%.

### Vì sao không dùng BK-tree

Đo một lần bằng chương trình Java riêng (không nằm trong repo) trên 20 000 hash, T = 6, chỉ đếm số cặp trong ngưỡng:

| Bộ hash | Vét cạn (ms) | BK-tree (ms) | Phần cặp BK-tree phải thăm |
| --- | --- | --- | --- |
| Ngẫu nhiên đều | 88 | 5 843 | 28% |
| Có cụm nhỏ | 71 | 2 696 | 25% |
| Ít entropy (mỗi bit bằng 1 với xác suất 0,2) | 137 | 5 427 | 49% |
| Có cụm nhỏ và 3 000 ảnh trùng hash | 126 | 1 538 | 18% |

Khoảng cách Hamming giữa hai hash 64 bit ngẫu nhiên có độ lệch chuẩn 4 bit, nên bán kính 6 không cắt được nhiều nhánh. Mỗi lần thăm nút lại đắt hơn một phép XOR + popcount trên mảng liền nhau. Chia hash thành T + 1 khúc rồi tra bảng (multi-index) nhanh hơn vét cạn khi hash thưa (27 ms), nhưng mất 9 877 ms với cụm 3 000 ảnh trùng hash và phụ thuộc T.

## Quyết định

Đã ghi vào SD §5.3:

- **Quét toàn thư viện so mọi cặp bằng vét cạn, không dùng BK-tree, và không lưu danh sách cặp.** 20 000 ảnh mất dưới 0,4 s trên JVM, kể cả khi có cụm 3 000 ảnh gần giống nhau.

- **Loại ảnh tối và ảnh chụp màn hình khỏi bước tìm ảnh tương tự.** Hai loại này chỉ được xét ở tầng trùng 100%. Ảnh chụp màn hình được nhận diện như §5.6. Ảnh tối được nhận diện theo độ sáng trung bình của thumbnail: `brightness < 40`, đo ở bảng độ sáng trên, vẫn `[HYP]` vì chỉ là ảnh tổng hợp.
- **T = 6, W = 30 phút.** "Precision cao" được hiểu là không có FP nào trên ảnh thường ở cả 5 seed, chứ không dùng ngưỡng 0,99 (T = 12). Lý do: nhầm hai ảnh khác nhau có thể dẫn tới xoá nhầm.
- Cả hai giá trị chỉ mới đo trên ảnh tổng hợp. Cần kiểm lại trên ảnh thật (§11 mục 4).
