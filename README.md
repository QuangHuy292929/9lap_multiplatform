# 9 bài lab Flutter

Mỗi thư mục là một dự án Flutter độc lập. Các lệnh dưới đây chạy trong terminal, bắt đầu từ thư mục gốc của repo.

| Lab | Thư mục | Ứng dụng | Kiến thức chính |
|---|---|---|---|
| 1 | `i_am_rich` | I Am Rich | Widget cơ bản, tài nguyên hình ảnh |
| 2 | `micard` | MiCard | Bố cục, font tuỳ chỉnh, `Card`, `ListTile` |
| 3 | `dice` | Dice | `StatefulWidget`, số ngẫu nhiên (chạm xúc xắc để lắc) |
| 4 | `magic_8_ball` | Magic 8 Ball | Trạng thái, sự kiện chạm (chạm quả cầu để hỏi) |
| 5 | `xylophone` | Xylophone | Package `audioplayers` |
| 6 | `quizzler` | Quizzler | Class, `List`, xử lý logic |
| 7 | `destini` | Destini | Hướng đối tượng, `Visibility` |
| 8 | `bmi_calculator` | BMI Calculator | Widget tái sử dụng, `Navigator` |
| 9 | `clima` | Clima | `http`, JSON, `geolocator` (**cần API key**) |

## 1. Yêu cầu

- Flutter 3.47.9 trở lên (Dart 3.13.7 trở lên).
- Để chạy trên Android: Android SDK, kèm điện thoại hoặc máy ảo.
- Để chạy trên web: Chrome hoặc Chromium.

Kiểm tra môi trường:

```bash
flutter doctor
```

## 2. Tải mã nguồn

```bash
git clone https://github.com/QuangHuy292929/9lap_multiplatform.git
cd 9lap_multiplatform
```

## 3. Chuẩn bị thiết bị

**Điện thoại Android:** bật *Tùy chọn nhà phát triển* (bấm 7 lần vào *Số bản dựng*), bật *Gỡ lỗi USB*, cắm cáp và chọn *Cho phép* trên điện thoại.

**Máy ảo:**

```bash
flutter emulators                  # xem danh sách
flutter emulators --launch <id>
```

Xem các thiết bị đang sẵn sàng:

```bash
flutter devices
```

## 4. Chạy một lab (Lab 1 đến Lab 8)

Thay `dice` bằng thư mục của lab muốn chạy:

```bash
cd dice
flutter pub get
flutter run
```

Nếu có nhiều thiết bị, chọn bằng `-d`:

```bash
flutter run -d <device-id>   # điện thoại hoặc máy ảo
flutter run -d chrome        # trình duyệt
```

Khi app đang chạy: nhấn `r` để hot reload, `R` để khởi động lại, `q` để thoát.

## 5. Chạy Lab 9 (Clima)

Clima lấy dữ liệu từ OpenWeatherMap nên cần API key. Repo không kèm key.

1. Đăng ký miễn phí tại <https://home.openweathermap.org/users/sign_up>.
2. Lấy key tại <https://home.openweathermap.org/api_keys>.
3. Tạo file `clima/env.json` với nội dung:

   ```json
   {
     "OWM_API_KEY": "dán_key_của_bạn_vào_đây"
   }
   ```

4. Chạy:

   ```bash
   cd clima
   flutter pub get
   flutter run --dart-define-from-file=env.json
   ```

Khi app hỏi quyền vị trí, chọn cho phép để xem thời tiết tại chỗ. Nếu không lấy được vị trí, app hiện thời tiết Hà Nội. Bạn cũng có thể gõ tên thành phố rồi bấm **Search**.

`env.json` đã nằm trong `.gitignore`. Key được nhúng vào file APK khi build, vì vậy không nên chia sẻ APK của Clima.

## 6. Build APK và cài lên điện thoại

Một lab:

```bash
cd dice
flutter build apk --release
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

Với Clima, lệnh build là:

```bash
flutter build apk --release --dart-define-from-file=env.json
```

Cài cả 9 app (cần tạo `clima/env.json` trước). Đoạn này dùng cú pháp bash; nếu dùng shell khác, gõ `bash` trước:

```bash
for p in i_am_rich micard dice magic_8_ball xylophone quizzler destini bmi_calculator clima; do
  (
    cd "$p" || exit 1
    extra=""
    [ "$p" = clima ] && extra="--dart-define-from-file=env.json"
    flutter build apk --release $extra &&
      adb install -r build/app/outputs/flutter-apk/app-release.apk
  ) || echo "LỖI: $p"
done
```

Nếu đang cắm nhiều thiết bị, thêm `-s <device-id>` ngay sau `adb`.

## 7. Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| `flutter pub get` báo phiên bản SDK không phù hợp | Chạy `flutter upgrade` |
| `flutter devices` không thấy điện thoại | Kiểm tra *Gỡ lỗi USB*, cáp, và hộp thoại *Cho phép* trên máy; chạy `adb devices` |
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | Gỡ bản cũ: `adb uninstall com.lab.<tên_thư_mục>`, rồi cài lại |
| Clima báo "Thiếu API key" | Chạy hoặc build kèm `--dart-define-from-file=env.json` |
| Clima báo "Lỗi máy chủ (401)" | Key sai, hoặc key mới tạo chưa được kích hoạt; kiểm tra lại và thử sau |
