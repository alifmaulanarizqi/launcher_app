# Launcher App

Flutter app utama yang berfungsi sebagai launcher dengan tab navigation.
Mengembedkan `flutter_app` sebagai package dan `kotlin_app` via PlatformView.

## Menjalankan
```bash
flutter pub get
flutter run
```

## Dependensi
- `flutter_app` — via local path (`../flutter_app`)
- `kotlin_app` — via Android PlatformView (`kotlin-app-view`)

## Cara Kerja Tab
| Tab | Isi | Cara Embed |
|-----|-----|------------|
| Home | Launcher screen | Widget biasa |
| Flutter App | HomeScreen dari flutter_app | Import sebagai package |
| Kotlin App | KotlinApp native view | PlatformView (Android) / Placeholder (iOS) |

## Integrasi Kotlin App (Lanjutan)
Setelah `kotlin_app` dijadikan Android library module, tambahkan ke `android/app/build.gradle`:
```gradle
dependencies {
    implementation project(':kotlin_app')
}
```
Lalu replace `buildKotlinAppView()` di `MainActivity.kt` dengan import dari module tersebut.
